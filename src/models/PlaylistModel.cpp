#include "PlaylistModel.h"

PlaylistModel::PlaylistModel(QObject *parent) : QAbstractListModel(parent) {}

int PlaylistModel::rowCount(const QModelIndex &parent) const {
    if (parent.isValid()) return 0;
    return m_playlists.size();
}

QVariant PlaylistModel::data(const QModelIndex &index, int role) const {
    if (!index.isValid() || index.row() < 0 || index.row() >= m_playlists.size())
        return {};
    const Playlist &p = m_playlists.at(index.row());
    switch (role) {
    case IdRole: return p.id;
    case TitleRole: return p.title;
    case DescriptionRole: return p.description;
    case CoverUrlRole: return p.coverUrl;
    default: return {};
    }
}

QHash<int, QByteArray> PlaylistModel::roleNames() const {
    return {
        {IdRole, "id"},
        {TitleRole, "title"},
        {DescriptionRole, "description"},
        {CoverUrlRole, "coverUrl"},
    };
}

void PlaylistModel::setPlaylists(const QVector<Playlist> &playlists) {
    beginResetModel();
    m_playlists = playlists;
    endResetModel();
    emit countChanged();
}

Playlist PlaylistModel::playlistAt(int row) const {
    if (row < 0 || row >= m_playlists.size()) return {};
    return m_playlists.at(row);
}
