#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QFontDatabase>
#include <QUrl>

int main(int argc, char *argv[]) {
    // AppIcon.qml reads bundled qrc:/assets/icons/*.svg via XMLHttpRequest to
    // recolor them; Qt blocks XHR reads of local/qrc files unless opted in.
    qputenv("QML_XHR_ALLOW_FILE_READ", "1");

    QGuiApplication app(argc, argv);
    QGuiApplication::setOrganizationName(QStringLiteral("StreamBeats"));
    QGuiApplication::setApplicationName(QStringLiteral("StreamBeats"));

    QFontDatabase::addApplicationFont(QStringLiteral(":/assets/fonts/Manrope.ttf"));

    // All backend types (Settings, PlayerController, HomeController, ...) are
    // QML_SINGLETON-registered via qt_add_qml_module; the engine instantiates
    // them lazily on first use from QML. See README.md for the backend contract.
    QQmlApplicationEngine engine;
    engine.load(QUrl(QStringLiteral("qrc:/qt/qml/StreamBeats/qml/Main.qml")));

    if (engine.rootObjects().isEmpty())
        return -1;

    return app.exec();
}
