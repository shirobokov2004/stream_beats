#include "Settings.h"
#include <QQmlEngine>
#include <QJSEngine>
#include <algorithm>

Settings::Settings(QObject *parent) : QObject(parent) {}

Settings *Settings::instance() {
    static Settings *inst = new Settings;
    return inst;
}

Settings *Settings::create(QQmlEngine *, QJSEngine *) {
    return instance();
}

void Settings::setThemePreset(const QString &v) {
    if (m_themePreset == v) return;
    m_themePreset = v;
    emit themePresetChanged();
}

void Settings::setAccentColor(const QColor &v) {
    if (m_accentColor == v) return;
    m_accentColor = v;
    emit accentColorChanged();
}

void Settings::setFontFamily(const QString &v) {
    if (m_fontFamily == v) return;
    m_fontFamily = v;
    emit fontFamilyChanged();
}

void Settings::setUiScale(qreal v) {
    v = std::clamp(v, 0.8, 1.5);
    if (qFuzzyCompare(m_uiScale, v)) return;
    m_uiScale = v;
    emit uiScaleChanged();
}

void Settings::setDefaultVolume(qreal v) {
    v = std::clamp(v, 0.0, 1.0);
    if (qFuzzyCompare(m_defaultVolume, v)) return;
    m_defaultVolume = v;
    emit defaultVolumeChanged();
}

void Settings::setCrossfadeEnabled(bool v) {
    if (m_crossfadeEnabled == v) return;
    m_crossfadeEnabled = v;
    emit crossfadeEnabledChanged();
}

void Settings::setCrossfadeSeconds(int v) {
    v = std::clamp(v, 0, 12);
    if (m_crossfadeSeconds == v) return;
    m_crossfadeSeconds = v;
    emit crossfadeSecondsChanged();
}

void Settings::setNormalizeVolume(bool v) {
    if (m_normalizeVolume == v) return;
    m_normalizeVolume = v;
    emit normalizeVolumeChanged();
}

void Settings::setAudioQuality(AudioQuality v) {
    if (m_audioQuality == v) return;
    m_audioQuality = v;
    emit audioQualityChanged();
}

void Settings::setLanguage(const QString &v) {
    if (m_language == v) return;
    m_language = v;
    emit languageChanged();
}

void Settings::setLaunchAtStartup(bool v) {
    if (m_launchAtStartup == v) return;
    m_launchAtStartup = v;
    emit launchAtStartupChanged();
}

void Settings::setCloseToTray(bool v) {
    if (m_closeToTray == v) return;
    m_closeToTray = v;
    emit closeToTrayChanged();
}

void Settings::resetToDefaults() {
    setThemePreset(QStringLiteral("Dark"));
    setAccentColor(QColor(QStringLiteral("#E9D24B")));
    setFontFamily(QStringLiteral("Manrope"));
    setUiScale(1.0);
    setDefaultVolume(0.75);
    setCrossfadeEnabled(false);
    setCrossfadeSeconds(5);
    setNormalizeVolume(true);
    setAudioQuality(Normal);
    setLanguage(QStringLiteral("English"));
    setLaunchAtStartup(false);
    setCloseToTray(true);
}

QStringList Settings::availableFonts() const {
    return {QStringLiteral("Manrope"), QStringLiteral("Arial"), QStringLiteral("Georgia"), QStringLiteral("Courier New")};
}

QStringList Settings::availableThemes() const {
    return {QStringLiteral("Dark"), QStringLiteral("Midnight"), QStringLiteral("Amoled")};
}

QStringList Settings::availableLanguages() const {
    return {QStringLiteral("English"), QStringLiteral("Spanish"), QStringLiteral("German"), QStringLiteral("Russian")};
}
