#include "PlayerController.h"
#include <QUrl>
#include <algorithm>
#include <random>

static PlayerController* s_instance = nullptr;

PlayerController::PlayerController(QObject *parent) : QObject(parent) {
    s_instance = this;

    // Инициализация реального плеера и аудиовыхода (Qt 6)
    m_player = new QMediaPlayer(this);
    m_player->setLoops(1);
    m_audioOutput = new QAudioOutput(this);
    m_player->setAudioOutput(m_audioOutput);

    // Устанавливаем начальную громкость в аудиовыход
    m_audioOutput->setVolume(m_volume);

    // Подключаем сигналы плеера к нашей QML-логике
    connect(m_player, &QMediaPlayer::positionChanged, this, [this](qint64 position) {
        m_positionMs = static_cast<int>(position);
        emit positionChanged();
    });

    connect(m_player, &QMediaPlayer::durationChanged, this, [this](qint64 duration) {
        if (m_hasTrack) {
            m_current.durationMs = static_cast<int>(duration);
            emit trackChanged(); // Обновляем длительность в интерфейсе
        }
    });

    connect(m_player, &QMediaPlayer::playbackStateChanged, this, [this](QMediaPlayer::PlaybackState state) {
        bool playing = (state == QMediaPlayer::PlayingState);
        if (m_isPlaying != playing) {
            m_isPlaying = playing;
            emit isPlayingChanged();
        }

        // Автопереключение, когда трек доиграл до конца
        if (state == QMediaPlayer::StoppedState && m_player->mediaStatus() == QMediaPlayer::EndOfMedia) {
            advance(false); // false означает автоматический переход
        }
    });
}

PlayerController *PlayerController::create(QQmlEngine *, QJSEngine *) {
    return instance();
}

PlayerController *PlayerController::instance() {
    if (!s_instance) {
        s_instance = new PlayerController();
    }
    return s_instance;
}

// --- Свойства Времени и Прогресса ---

QString PlayerController::positionText() const {
    int seconds = (m_positionMs / 1000) % 60;
    int minutes = (m_positionMs / (1000 * 60)) % 60;
    return QString("%1:%2").arg(minutes, 2, 10, QChar('0')).arg(seconds, 2, 10, QChar('0'));
}

QString PlayerController::durationText() const {
    if (!m_hasTrack) return "00:00";
    int duration = m_player->duration();
    int seconds = (duration / 1000) % 60;
    int minutes = (duration / (1000 * 60)) % 60;
    return QString("%1:%2").arg(minutes, 2, 10, QChar('0')).arg(seconds, 2, 10, QChar('0'));
}

qreal PlayerController::progress() const {
    qint64 duration = m_player->duration();
    if (!m_hasTrack || duration <= 0) return 0.0;
    return static_cast<qreal>(m_positionMs) / duration;
}

void PlayerController::setVolume(qreal v) {
    qreal clamped = std::clamp(v, 0.0, 1.0);
    if (qFuzzyCompare(m_volume, clamped)) return;
    m_volume = clamped;
    
    if (m_audioOutput) {
        m_audioOutput->setVolume(m_volume); // Передаем громкость в систему
    }
    emit volumeChanged();
}

// --- Управление воспроизведением ---

void PlayerController::play() {
    if (!m_hasTrack && !m_queue.isEmpty()) {
        setCurrentIndex(0, true);
    }
    if (m_hasTrack) {
        m_player->play();
    }
}

void PlayerController::pause() {
    m_player->pause();
}

void PlayerController::toggle() {
    if (m_player->playbackState() == QMediaPlayer::PlayingState) {
        pause();
    } else {
        play();
    }
}

void PlayerController::seek(qreal fraction) {
    if (!m_hasTrack) return;
    fraction = std::clamp(fraction, 0.0, 1.0);
    qint64 targetPos = static_cast<qint64>(fraction * m_player->duration());
    m_player->setPosition(targetPos);
}

// --- Логика очереди и навигации ---

void PlayerController::playQueue(const QVector<Track> &queue, int startIndex) {
    if (queue.isEmpty()) return;
    m_queue = queue;
    startIndex = std::clamp(startIndex, 0, static_cast<int>(m_queue.size() - 1));

    if (m_shuffle) {
        loadShuffleOrder(startIndex);
        setCurrentIndex(0, true); 
    } else {
        setCurrentIndex(startIndex, true);
    }

    play();
}

void PlayerController::next() {
    advance(true); // true = принудительный клик пользователя (всегда переключает)
}

void PlayerController::previous() {
    if (m_queue.isEmpty()) return;

    // Если трек играет дольше 3 секунд, сбрасываем в начало
    if (m_positionMs > 3000) {
        m_player->setPosition(0);
        return;
    }

    int prevIndex = m_currentIndex - 1;
    if (prevIndex >= 0) {
        setCurrentIndex(prevIndex, true);
        play();
    } else if (m_repeatMode == RepeatMode::All) {
        int lastIndex = m_shuffle ? m_shuffleOrder.size() - 1 : m_queue.size() - 1;
        setCurrentIndex(lastIndex, true);
        play();
    }
}

void PlayerController::advance(bool wrapIfNeeded) {
    if (m_queue.isEmpty()) return;

    // Режим: Повтор одного трека (срабатывает только при автозавершении)
    if (m_repeatMode == RepeatMode::One && !wrapIfNeeded) {
        m_player->setPosition(0);
        m_player->play();
        return;
    }

    int maxCount = m_shuffle ? m_shuffleOrder.size() : m_queue.size();
    int nextIndex = m_currentIndex + 1;

    if (nextIndex < maxCount) {
        setCurrentIndex(nextIndex, true);
        play();
    } else if (m_repeatMode == RepeatMode::All) {
        setCurrentIndex(0, true);
        play();
    } else {
        // Очередь треков завершена
        m_player->stop();
        m_positionMs = 0;
        emit positionChanged();
    }
}

void PlayerController::setCurrentIndex(int index, bool resetPosition) {
    if (m_queue.isEmpty()) return;

    m_currentIndex = index;
    int realIndex = m_shuffle ? m_shuffleOrder[m_currentIndex] : m_currentIndex;
    m_current = m_queue[realIndex];
    m_hasTrack = true;

    // Загружаем реальный источник (локальный файл или URL из интернета)
    // Поддерживаются форматы: "file:///path/to/music.mp3" или "http://..."
    m_player->setSource(m_current.url); 

    if (resetPosition) {
        m_positionMs = 0;
    }

    m_isLiked = false; 

    emit trackChanged();
    emit positionChanged();
    emit isLikedChanged();
}

// --- Перемешивание и повторы (остались без изменений) ---

void PlayerController::toggleShuffle() {
    m_shuffle = !m_shuffle;
    emit shuffleChanged();

    if (m_queue.isEmpty()) return;

    if (m_shuffle) {
        int currentRealIndex = m_shuffle ? m_shuffleOrder[m_currentIndex] : m_currentIndex;
        loadShuffleOrder(currentRealIndex);
        m_currentIndex = 0; 
    } else {
        if (m_currentIndex >= 0 && m_currentIndex < m_shuffleOrder.size()) {
            m_currentIndex = m_shuffleOrder[m_currentIndex];
        }
    }
}

void PlayerController::loadShuffleOrder(int keepCurrentIndex) {
    m_shuffleOrder.clear();
    m_shuffleOrder.reserve(m_queue.size());

    for (int i = 0; i < m_queue.size(); ++i) {
        if (i != keepCurrentIndex) m_shuffleOrder.append(i);
    }

    std::random_device rd;
    std::mt19937 g(rd());
    std::shuffle(m_shuffleOrder.begin(), m_shuffleOrder.end(), g);
    m_shuffleOrder.insert(0, keepCurrentIndex);
}

void PlayerController::cycleRepeat() {
    m_repeatMode = static_cast<RepeatMode>((m_repeatMode + 1) % 3);
    emit repeatModeChanged();
}

void PlayerController::toggleLike() {
    m_isLiked = !m_isLiked;
    emit isLikedChanged();
}

void PlayerController::playTrackFromPlaylist(const QString &playlistId, int index) {
    Q_UNUSED(playlistId);
    if (index >= 0 && index < m_queue.size()) {
        playQueue(m_queue, index);
    }
}

// Слот tick() теперь пустой, так как за все отвечает QMediaPlayer
void PlayerController::tick() {}
