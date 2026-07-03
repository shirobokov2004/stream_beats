#include "PlayerController.h"
#include "../settings/Settings.h"
#include "../mockdata/MockData.h"
#include "../util/Format.h"
#include <algorithm>
#include <random>

PlayerController::PlayerController(QObject *parent) : QObject(parent) {
    m_volume = Settings::instance()->defaultVolume();
    m_timer.setInterval(250);
    connect(&m_timer, &QTimer::timeout, this, &PlayerController::tick);
}

PlayerController *PlayerController::instance() {
    static PlayerController *inst = new PlayerController;
    return inst;
}

PlayerController *PlayerController::create(QQmlEngine *, QJSEngine *) {
    return instance();
}

QString PlayerController::positionText() const { return formatDurationMs(m_positionMs); }
QString PlayerController::durationText() const { return formatDurationMs(m_current.durationMs); }

qreal PlayerController::progress() const {
    if (m_current.durationMs <= 0) return 0.0;
    return qreal(m_positionMs) / qreal(m_current.durationMs);
}

void PlayerController::setVolume(qreal v) {
    v = std::clamp(v, 0.0, 1.0);
    if (qFuzzyCompare(m_volume, v)) return;
    m_volume = v;
    emit volumeChanged();
}

void PlayerController::loadShuffleOrder(int keepCurrentIndex) {
    m_shuffleOrder.resize(m_queue.size());
    for (int i = 0; i < m_queue.size(); ++i) m_shuffleOrder[i] = i;

    std::random_device rd;
    std::mt19937 gen(rd());
    std::shuffle(m_shuffleOrder.begin(), m_shuffleOrder.end(), gen);

    if (keepCurrentIndex >= 0) {
        int pos = m_shuffleOrder.indexOf(keepCurrentIndex);
        if (pos > 0) m_shuffleOrder.swapItemsAt(0, pos);
    }
}

void PlayerController::setCurrentIndex(int index, bool resetPosition) {
    if (index < 0 || index >= m_queue.size()) return;
    m_currentIndex = index;
    m_current = m_queue.at(index);
    m_hasTrack = true;
    if (resetPosition) m_positionMs = 0;
    emit trackChanged();
    emit positionChanged();
}

void PlayerController::playQueue(const QVector<Track> &queue, int startIndex) {
    if (queue.isEmpty()) return;
    m_queue = queue;
    startIndex = std::clamp(startIndex, 0, int(m_queue.size()) - 1);

    if (m_shuffle)
        loadShuffleOrder(startIndex);

    setCurrentIndex(startIndex, true);
    m_isPlaying = true;
    m_timer.start();
    emit isPlayingChanged();
}

void PlayerController::playTrackFromPlaylist(const QString &playlistId, int index) {
    const Playlist pl = MockData::playlistById(playlistId);
    if (pl.tracks.isEmpty()) return;
    playQueue(pl.tracks, index);
}

void PlayerController::play() {
    if (!m_hasTrack) return;
    if (m_isPlaying) return;
    m_isPlaying = true;
    m_timer.start();
    emit isPlayingChanged();
}

void PlayerController::pause() {
    if (!m_isPlaying) return;
    m_isPlaying = false;
    m_timer.stop();
    emit isPlayingChanged();
}

void PlayerController::toggle() {
    if (m_isPlaying) pause(); else play();
}

namespace {
int indexInOrder(const QVector<int> &order, int value) {
    return order.indexOf(value);
}
} // namespace

void PlayerController::advance(bool /*wrapIfNeeded*/) {
    if (m_queue.isEmpty()) return;

    if (m_shuffle) {
        int pos = indexInOrder(m_shuffleOrder, m_currentIndex);
        pos++;
        if (pos >= m_shuffleOrder.size()) {
            if (m_repeatMode == All) {
                loadShuffleOrder(-1);
                pos = 0;
            } else {
                pause();
                m_positionMs = 0;
                emit positionChanged();
                return;
            }
        }
        setCurrentIndex(m_shuffleOrder.at(pos), true);
    } else {
        int next = m_currentIndex + 1;
        if (next >= m_queue.size()) {
            if (m_repeatMode == All) {
                next = 0;
            } else {
                pause();
                m_positionMs = 0;
                emit positionChanged();
                return;
            }
        }
        setCurrentIndex(next, true);
    }
}

void PlayerController::next() {
    if (!m_hasTrack) return;
    advance(true);
}

void PlayerController::previous() {
    if (!m_hasTrack) return;
    if (m_positionMs > 3000) {
        m_positionMs = 0;
        emit positionChanged();
        return;
    }

    if (m_shuffle) {
        int pos = indexInOrder(m_shuffleOrder, m_currentIndex);
        pos--;
        if (pos < 0) pos = m_shuffleOrder.isEmpty() ? 0 : m_shuffleOrder.size() - 1;
        if (pos >= 0 && pos < m_shuffleOrder.size())
            setCurrentIndex(m_shuffleOrder.at(pos), true);
    } else {
        int prev = m_currentIndex - 1;
        if (prev < 0) prev = m_queue.size() - 1;
        setCurrentIndex(prev, true);
    }
}

void PlayerController::seek(qreal fraction) {
    if (!m_hasTrack) return;
    fraction = std::clamp(fraction, 0.0, 1.0);
    m_positionMs = int(fraction * m_current.durationMs);
    emit positionChanged();
}

void PlayerController::toggleShuffle() {
    m_shuffle = !m_shuffle;
    if (m_shuffle) loadShuffleOrder(m_currentIndex);
    emit shuffleChanged();
}

void PlayerController::cycleRepeat() {
    switch (m_repeatMode) {
    case Off: m_repeatMode = All; break;
    case All: m_repeatMode = One; break;
    case One: m_repeatMode = Off; break;
    }
    emit repeatModeChanged();
}

void PlayerController::toggleLike() {
    m_isLiked = !m_isLiked;
    emit isLikedChanged();
}

void PlayerController::tick() {
    if (!m_isPlaying) return;
    m_positionMs += m_timer.interval();
    if (m_positionMs >= m_current.durationMs) {
        if (m_repeatMode == One) {
            m_positionMs = 0;
        } else {
            advance(true);
            return;
        }
    }
    emit positionChanged();
}
