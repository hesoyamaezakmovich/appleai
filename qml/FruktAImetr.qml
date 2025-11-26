import QtQuick 2.6
import Sailfish.Silica 1.0
import QtMultimedia 5.6
import ru.tk.fruktaimetr 1.0

ApplicationWindow {
    id: rootWindow
    initialPage: Component { MainPage { } }
    cover: Qt.resolvedUrl("cover/DefaultCoverPage.qml")
    allowedOrientations: defaultAllowedOrientations
}
