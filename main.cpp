#include <QApplication>
#include <QQmlApplicationEngine>
#include <dronebridge.h>
#include <imageprovider.h>
#include <QQmlContext>

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);


    auto imageProvider = new ImageProvider();
    auto bridge = new DroneBridge(nullptr, imageProvider);

    engine.addImageProvider("drone_camera", imageProvider);

    engine.rootContext()->setContextProperty("drone", bridge);


    engine.loadFromModule("Drone", "Main");



    return app.exec();
}
