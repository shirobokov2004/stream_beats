#include "TrackModel.h"
#include "../util/Format.h"

TrackModel::TrackModel(QObject *parent) : QAbstractListModel(parent) {}

int TrackModel::rowCount(const QModelIndex &parent) const {
    if (parent.isValid()) return 0;
    return m_tracks.size();
}

QVariant TrackModel::data(const QModelIndex &index, int role) const {
    if (!index.isValid() || index.row() < 0 || index.row() >= m_tracks.size())
        return {};
    const Track &t = m_tracks.at(index.row());
    switch (role) {
    case IdRole: return t.id;
    case TitleRole: return t.title;
    case ArtistRole: return t.artist;
    case AlbumRole: return t.album;
    case DurationTextRole: return formatDurationMs(t.durationMs);
    case CoverUrlRole: return t.coverUrl;
    case IsPlayingRole: return !m_playingId.isEmpty() && t.id == m_playingId;
    default: return {};
    }
}

QHash<int, QByteArray> TrackModel::roleNames() const {
    return {
        {IdRole, "id"},
        {TitleRole, "title"},
        {ArtistRole, "artist"},
        {AlbumRole, "album"},
        {DurationTextRole, "durationText"},
        {CoverUrlRole, "coverUrl"},
        {IsPlayingRole, "isPlaying"},
    };
}

void TrackModel::setTracks(const QVector<Track> &tracks) {
    beginResetModel();
    m_tracks = tracks;
    endResetModel();
    emit countChanged();
}

Track TrackModel::trackAt(int row) const {
    if (row < 0 || row >= m_tracks.size()) return {};
    return m_tracks.at(row);
}

void TrackModel::setPlayingId(const QString &id) {
    if (m_playingId == id) return;
    m_playingId = id;
    if (!m_tracks.isEmpty())
        emit dataChanged(index(0), index(m_tracks.size() - 1), {IsPlayingRole});
}
