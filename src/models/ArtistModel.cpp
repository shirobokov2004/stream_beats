#include "ArtistModel.h"

ArtistModel::ArtistModel(QObject *parent) : QAbstractListModel(parent) {}

int ArtistModel::rowCount(const QModelIndex &parent) const {
    if (parent.isValid()) return 0;
    return m_artists.size();
}

QVariant ArtistModel::data(const QModelIndex &index, int role) const {
    if (!index.isValid() || index.row() < 0 || index.row() >= m_artists.size())
        return {};
    const Artist &a = m_artists.at(index.row());
    switch (role) {
    case IdRole: return a.id;
    case NameRole: return a.name;
    case FollowersRole: return static_cast<qlonglong>(a.followers);
    case ImageUrlRole: return a.imageUrl;
    default: return {};
    }
}

QHash<int, QByteArray> ArtistModel::roleNames() const {
    return {
        {IdRole, "id"},
        {NameRole, "name"},
        {FollowersRole, "followers"},
        {ImageUrlRole, "imageUrl"},
    };
}

void ArtistModel::setArtists(const QVector<Artist> &artists) {
    beginResetModel();
    m_artists = artists;
    endResetModel();
    emit countChanged();
}

Artist ArtistModel::artistAt(int row) const {
    if (row < 0 || row >= m_artists.size()) return {};
    return m_artists.at(row);
}
