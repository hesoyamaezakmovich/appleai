import QtQuick 2.6
import Sailfish.Silica 1.0

CoverBackground {
    Label {
        id: label
        anchors.centerIn: parent
        text: "ФруктAI\nметр"
        font.pixelSize: Theme.fontSizeLarge
        font.bold: true
        horizontalAlignment: Text.AlignHCenter
    }

    Image {
        anchors {
            top: label.bottom
            topMargin: Theme.paddingLarge
            horizontalCenter: parent.horizontalCenter
        }
        width: Theme.iconSizeLarge
        height: Theme.iconSizeLarge
        source: "image://theme/icon-l-image"
    }
}
