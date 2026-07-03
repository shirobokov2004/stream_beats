#pragma once

#include <QObject>
#include <QColor>
#include <QStringList>
#include <qqmlintegration.h>
#include <QQmlEngine>
#include <QJSEngine>

// Backend contract: all appearance/playback/general preferences live here.
// Theme.qml derives every visual token from this singleton so changes apply live.
class Settings : public QObject {
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(QString themePreset READ themePreset WRITE setThemePreset NOTIFY themePresetChanged)
    Q_PROPERTY(QColor accentColor READ accentColor WRITE setAccentColor NOTIFY accentColorChanged)
    Q_PROPERTY(QString fontFamily READ fontFamily WRITE setFontFamily NOTIFY fontFamilyChanged)
    Q_PROPERTY(qreal uiScale READ uiScale WRITE setUiScale NOTIFY uiScaleChanged)

    Q_PROPERTY(qreal defaultVolume READ defaultVolume WRITE setDefaultVolume NOTIFY defaultVolumeChanged)
    Q_PROPERTY(bool crossfadeEnabled READ crossfadeEnabled WRITE setCrossfadeEnabled NOTIFY crossfadeEnabledChanged)
    Q_PROPERTY(int crossfadeSeconds READ crossfadeSeconds WRITE setCrossfadeSeconds NOTIFY crossfadeSecondsChanged)
    Q_PROPERTY(bool normalizeVolume READ normalizeVolume WRITE setNormalizeVolume NOTIFY normalizeVolumeChanged)
    Q_PROPERTY(AudioQuality audioQuality READ audioQuality WRITE setAudioQuality NOTIFY audioQualityChanged)

    Q_PROPERTY(QString language READ language WRITE setLanguage NOTIFY languageChanged)
    Q_PROPERTY(bool launchAtStartup READ launchAtStartup WRITE setLaunchAtStartup NOTIFY launchAtStartupChanged)
    Q_PROPERTY(bool closeToTray READ closeToTray WRITE setCloseToTray NOTIFY closeToTrayChanged)

public:
    enum AudioQuality { Low, Normal, High, Lossless };
    Q_ENUM(AudioQuality)

    explicit Settings(QObject *parent = nullptr);

    static Settings *create(QQmlEngine *, QJSEngine *);
    static Settings *instance();

    QString themePreset() const { return m_themePreset; }
    void setThemePreset(const QString &v);

    QColor accentColor() const { return m_accentColor; }
    void setAccentColor(const QColor &v);

    QString fontFamily() const { return m_fontFamily; }
    void setFontFamily(const QString &v);

    qreal uiScale() const { return m_uiScale; }
    void setUiScale(qreal v);

    qreal defaultVolume() const { return m_defaultVolume; }
    void setDefaultVolume(qreal v);

    bool crossfadeEnabled() const { return m_crossfadeEnabled; }
    void setCrossfadeEnabled(bool v);

    int crossfadeSeconds() const { return m_crossfadeSeconds; }
    void setCrossfadeSeconds(int v);

    bool normalizeVolume() const { return m_normalizeVolume; }
    void setNormalizeVolume(bool v);

    AudioQuality audioQuality() const { return m_audioQuality; }
    void setAudioQuality(AudioQuality v);

    QString language() const { return m_language; }
    void setLanguage(const QString &v);

    bool launchAtStartup() const { return m_launchAtStartup; }
    void setLaunchAtStartup(bool v);

    bool closeToTray() const { return m_closeToTray; }
    void setCloseToTray(bool v);

    Q_INVOKABLE void resetToDefaults();
    Q_INVOKABLE QStringList availableFonts() const;
    Q_INVOKABLE QStringList availableThemes() const;
    Q_INVOKABLE QStringList availableLanguages() const;

signals:
    void themePresetChanged();
    void accentColorChanged();
    void fontFamilyChanged();
    void uiScaleChanged();
    void defaultVolumeChanged();
    void crossfadeEnabledChanged();
    void crossfadeSecondsChanged();
    void normalizeVolumeChanged();
    void audioQualityChanged();
    void languageChanged();
    void launchAtStartupChanged();
    void closeToTrayChanged();

private:
    QString m_themePreset = QStringLiteral("Dark");
    QColor m_accentColor = QColor(QStringLiteral("#E9D24B"));
    QString m_fontFamily = QStringLiteral("Manrope");
    qreal m_uiScale = 1.0;

    qreal m_defaultVolume = 0.75;
    bool m_crossfadeEnabled = false;
    int m_crossfadeSeconds = 5;
    bool m_normalizeVolume = true;
    AudioQuality m_audioQuality = Normal;

    QString m_language = QStringLiteral("English");
    bool m_launchAtStartup = false;
    bool m_closeToTray = true;
};
