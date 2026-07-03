#pragma once

#include <QString>
#include <QChar>

inline QString formatDurationMs(int ms) {
    int totalSeconds = ms / 1000;
    int minutes = totalSeconds / 60;
    int seconds = totalSeconds % 60;
    return QStringLiteral("%1:%2").arg(minutes).arg(seconds, 2, 10, QChar('0'));
}

inline QString formatFollowers(qint64 count) {
    if (count >= 1000000)
        return QStringLiteral("%1M followers").arg(QString::number(count / 1000000.0, 'f', count % 1000000 == 0 ? 0 : 1));
    if (count >= 1000)
        return QStringLiteral("%1K followers").arg(QString::number(count / 1000.0, 'f', count % 1000 == 0 ? 0 : 1));
    return QStringLiteral("%1 followers").arg(count);
}
