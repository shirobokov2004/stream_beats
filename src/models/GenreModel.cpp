#include "GenreModel.h"

GenreModel::GenreModel(QObject *parent) : QAbstractListModel(parent) {}

int GenreModel::rowCount(const QModelIndex &parent) const {
    if (parent.isValid()) return 0;
    return m_genres.size();
}

QVariant GenreModel::data(const QModelIndex &index, int role) const {
    if (!index.isValid() || index.row() < 0 || index.row() >= m_genres.size())
        return {};
    const Genre &g = m_genres.at(index.row());
    switch (role) {
    case NameRole: return g.name;
    case ColorRole: return g.color;
    case ThumbnailUrlRole: return g.thumbnailUrl;
    default: return {};
    }
}

QHash<int, QByteArray> GenreModel::roleNames() const {
    return {
        {NameRole, "name"},
        {ColorRole, "color"},
        {ThumbnailUrlRole, "thumbnailUrl"},
    };
}

void GenreModel::setGenres(const QVector<Genre> &genres) {
    beginResetModel();
    m_genres = genres;
    endResetModel();
    emit countChanged();
}
