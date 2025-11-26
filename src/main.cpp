#ifdef QT_QML_DEBUG
#include <QtQuick>
#endif

#include <sailfishapp.h>
#include <QGuiApplication>
#include <QQuickView>
#include <QQmlContext>

#include "imageanalyzer.h"
#include "camerahandler.h"

int main(int argc, char *argv[])
{
    QScopedPointer<QGuiApplication> app(SailfishApp::application(argc, argv));
    
    app->setOrganizationName("ru.tk");
    app->setApplicationName("FruktAImetr");
    app->setApplicationVersion("1.0.0");

    qmlRegisterType<ImageAnalyzer>("ru.tk.fruktaimetr", 1, 0, "ImageAnalyzer");
    qmlRegisterType<CameraHandler>("ru.tk.fruktaimetr", 1, 0, "CameraHandler");

    QScopedPointer<QQuickView> view(SailfishApp::createView());
    
    view->setSource(SailfishApp::pathTo("qml/FruktAImetr.qml"));
    view->show();

    return app->exec();
}
