#pragma once

#include <QAbstractListModel>
#include <qqmlintegration.h>
#include "../mockdata/MockData.h"

class GenreModel : public QAbstractListModel {
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Provided by controllers")
    Q_PROPERTY(int count READ count NOTIFY countChanged)

public:
    enum Role {
        NameRole = Qt::UserRole + 1,
        ColorRole,
        ThumbnailUrlRole
    };
    Q_ENUM(Role)

    explicit GenreModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;

    void setGenres(const QVector<Genre> &genres);
    int count() const { return m_genres.size(); }

signals:
    void countChanged();

private:
    QVector<Genre> m_genres;
};
