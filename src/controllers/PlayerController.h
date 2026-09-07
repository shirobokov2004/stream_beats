#pragma once

#include <QObject>
#include <QVector>
#include <qqmlintegration.h>
#include <QQmlEngine>
#include <QJSEngine>
#include <QMediaPlayer>
#include <QAudioOutput>
#include "../types/Track.h"

// Global playback surface. QML talks only to this interface; a real backend
// swaps the QTimer simulation in the .cpp for actual audio decoding/output
// without touching any property, signal, or invokable below.
class PlayerController : public QObject {
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(bool hasTrack READ hasTrack NOTIFY trackChanged)
    Q_PROPERTY(QString title READ title NOTIFY trackChanged)
    Q_PROPERTY(QString artist READ artist NOTIFY trackChanged)
    Q_PROPERTY(QString coverUrl READ coverUrl NOTIFY trackChanged)
    Q_PROPERTY(bool isPlaying READ isPlaying NOTIFY isPlayingChanged)
    Q_PROPERTY(int positionMs READ positionMs NOTIFY positionChanged)
    Q_PROPERTY(int durationMs READ durationMs NOTIFY trackChanged)
    Q_PROPERTY(QString positionText READ positionText NOTIFY positionChanged)
    Q_PROPERTY(QString durationText READ durationText NOTIFY trackChanged)
    Q_PROPERTY(qreal progress READ progress NOTIFY positionChanged)
    Q_PROPERTY(bool shuffle READ shuffle NOTIFY shuffleChanged)
    Q_PROPERTY(RepeatMode repeatMode READ repeatMode NOTIFY repeatModeChanged)
    Q_PROPERTY(qreal volume READ volume WRITE setVolume NOTIFY volumeChanged)
    Q_PROPERTY(bool isLiked READ isLiked NOTIFY isLikedChanged)
    Q_PROPERTY(QString currentTrackId READ currentTrackId NOTIFY trackChanged)

public:
    enum RepeatMode { Off, All, One };
    Q_ENUM(RepeatMode)

    explicit PlayerController(QObject *parent = nullptr);

    static PlayerController *create(QQmlEngine *, QJSEngine *);
    static PlayerController *instance();

    bool hasTrack() const { return m_hasTrack; }
    QString title() const { return m_current.title; }
    QString artist() const { return m_current.artist; }
    QString coverUrl() const { return m_current.coverUrl; }
    bool isPlaying() const { return m_isPlaying; }
    int positionMs() const { return m_positionMs; }
    int durationMs() const { return m_current.durationMs; }
    QString positionText() const;
    QString durationText() const;
    qreal progress() const;
    bool shuffle() const { return m_shuffle; }
    RepeatMode repeatMode() const { return m_repeatMode; }
    qreal volume() const { return m_volume; }
    Q_INVOKABLE void setVolume(qreal v);
    bool isLiked() const { return m_isLiked; }
    QString currentTrackId() const { return m_current.id; }

    // Used by other controllers (Playlist/Artist) to start a playback queue.
    void playQueue(const QVector<Track> &queue, int startIndex);

    Q_INVOKABLE void play();
    Q_INVOKABLE void pause();
    Q_INVOKABLE void toggle();
    Q_INVOKABLE void next();
    Q_INVOKABLE void previous();
    Q_INVOKABLE void seek(qreal fraction);
    Q_INVOKABLE void toggleShuffle();
    Q_INVOKABLE void cycleRepeat();
    Q_INVOKABLE void toggleLike();
    Q_INVOKABLE void playTrackFromPlaylist(const QString &playlistId, int index);

signals:
    void trackChanged();
    void isPlayingChanged();
    void positionChanged();
    void shuffleChanged();
    void repeatModeChanged();
    void volumeChanged();
    void isLikedChanged();

private slots:
    void tick();

private:
    void loadShuffleOrder(int keepCurrentIndex);
    void advance(bool wrapIfNeeded);
    void setCurrentIndex(int index, bool resetPosition);

    QMediaPlayer* m_player;
    QAudioOutput* m_audioOutput;
    QVector<Track> m_queue;
    QVector<int> m_shuffleOrder;
    int m_currentIndex = -1;
    Track m_current;
    bool m_hasTrack = false;
    bool m_isPlaying = false;
    int m_positionMs = 0;
    bool m_shuffle = false;
    RepeatMode m_repeatMode = Off;
    qreal m_volume = 0.75;
    bool m_isLiked = false;
};
