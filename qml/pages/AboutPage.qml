import QtQuick 2.6
import Sailfish.Silica 1.0

Page {
    id: aboutPage
    allowedOrientations: Orientation.All

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height

        Column {
            id: column
            width: parent.width
            spacing: Theme.paddingLarge

            PageHeader {
                title: "О приложении"
            }

            Label {
                text: "ФруктAIметр v1.0.0"
                font.pixelSize: Theme.fontSizeLarge
                font.bold: true
                color: Theme.highlightColor
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Label {
                text: "Анализ качества яблок с помощью искусственного интеллекта"
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.secondaryColor
                wrapMode: Text.WordWrap
                horizontalAlignment: Text.AlignHCenter
                anchors {
                    left: parent.left
                    right: parent.right
                    leftMargin: Theme.horizontalPageMargin
                    rightMargin: Theme.horizontalPageMargin
                }
            }

            Item {
                width: parent.width
                height: Theme.paddingLarge
            }

            SectionHeader {
                text: "Возможности"
            }

            Label {
                text: "• Классификация качества яблок\n" +
                      "• Распознавание объектов\n" +
                      "• Работа с камерой устройства\n" +
                      "• Анализ изображений из галереи\n" +
                      "• Офлайн обработка"
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.primaryColor
                wrapMode: Text.WordWrap
                anchors {
                    left: parent.left
                    right: parent.right
                    leftMargin: Theme.horizontalPageMargin
                    rightMargin: Theme.horizontalPageMargin
                }
            }

            Item {
                width: parent.width
                height: Theme.paddingMedium
            }

            SectionHeader {
                text: "Технологии"
            }

            Label {
                text: "• Qt/QML\n" +
                      "• OpenCV\n" +
                      "• YOLO11/YOLACT (планируется)\n" +
                      "• MLPack (планируется)\n" +
                      "• TensorFlow Lite (планируется)"
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.primaryColor
                wrapMode: Text.WordWrap
                anchors {
                    left: parent.left
                    right: parent.right
                    leftMargin: Theme.horizontalPageMargin
                    rightMargin: Theme.horizontalPageMargin
                }
            }

            Item {
                width: parent.width
                height: Theme.paddingMedium
            }

            SectionHeader {
                text: "Лицензия"
            }

            Label {
                text: "BSD-3-Clause License"
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.secondaryColor
                anchors {
                    left: parent.left
                    right: parent.right
                    leftMargin: Theme.horizontalPageMargin
                    rightMargin: Theme.horizontalPageMargin
                }
            }

            Item {
                width: parent.width
                height: Theme.paddingLarge
            }

            Label {
                text: "© 2025 Команда ФруктAIметр"
                font.pixelSize: Theme.fontSizeExtraSmall
                color: Theme.secondaryColor
                horizontalAlignment: Text.AlignHCenter
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }
}
