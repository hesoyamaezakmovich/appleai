import QtQuick 2.6
import Sailfish.Silica 1.0
import QtMultimedia 5.6
import com.fruktaimetr 1.0

Page {
    id: mainPage
    allowedOrientations: Orientation.All

    ImageAnalyzer {
        id: analyzer
        
        Component.onCompleted: {
            initializeModel()
        }
        
        onAnalysisCompleted: {
            resultText.text = result
            confidenceText.text = "Уверенность: " + (confidence * 100).toFixed(1) + "%"
        }
        
        onErrorOccurred: {
            resultText.text = "Ошибка: " + error
            confidenceText.text = ""
        }
    }
    
    CameraHandler {
        id: cameraHandler
        
        onImageCaptured: {
            previewImage.source = imagePath
            analyzer.analyzeImage(imagePath)
        }
    }

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height

        PullDownMenu {
            MenuItem {
                text: "О приложении"
                onClicked: pageStack.push(Qt.resolvedUrl("pages/AboutPage.qml"))
            }
        }

        Column {
            id: column
            width: parent.width
            spacing: Theme.paddingLarge

            PageHeader {
                title: "ФруктAIметр"
            }

            Label {
                text: "Анализ качества яблок с помощью ИИ"
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.secondaryColor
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
                height: Theme.paddingLarge
            }

            // Превью изображения
            Rectangle {
                id: imageContainer
                width: parent.width - 2 * Theme.horizontalPageMargin
                height: width * 0.75
                anchors.horizontalCenter: parent.horizontalCenter
                color: Theme.rgba(Theme.highlightBackgroundColor, 0.1)
                radius: Theme.paddingSmall

                Image {
                    id: previewImage
                    anchors.fill: parent
                    fillMode: Image.PreserveAspectFit
                    source: ""
                    visible: source != ""
                }

                Label {
                    anchors.centerIn: parent
                    text: "Загрузите изображение\nили сделайте снимок"
                    font.pixelSize: Theme.fontSizeMedium
                    color: Theme.secondaryColor
                    horizontalAlignment: Text.AlignHCenter
                    visible: previewImage.source == ""
                }

                BusyIndicator {
                    anchors.centerIn: parent
                    running: analyzer.isProcessing
                    size: BusyIndicatorSize.Large
                }
            }

            Item {
                width: parent.width
                height: Theme.paddingMedium
            }

            // Результаты анализа
            Column {
                width: parent.width - 2 * Theme.horizontalPageMargin
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: Theme.paddingSmall
                visible: resultText.text != ""

                Label {
                    id: resultText
                    width: parent.width
                    text: ""
                    font.pixelSize: Theme.fontSizeLarge
                    font.bold: true
                    color: {
                        if (text === "Хорошее яблоко") return "#4CAF50"
                        else if (text === "Плохое яблоко") return "#F44336"
                        else if (text === "Не яблоко") return "#FF9800"
                        else return Theme.primaryColor
                    }
                    horizontalAlignment: Text.AlignHCenter
                    wrapMode: Text.WordWrap
                }

                Label {
                    id: confidenceText
                    width: parent.width
                    text: ""
                    font.pixelSize: Theme.fontSizeMedium
                    color: Theme.secondaryColor
                    horizontalAlignment: Text.AlignHCenter
                }
            }

            Item {
                width: parent.width
                height: Theme.paddingLarge
            }

            // Кнопки действий
            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: Theme.paddingLarge

                Button {
                    text: "Камера"
                    onClicked: {
                        pageStack.push(cameraPage)
                    }
                }

                Button {
                    text: "Галерея"
                    onClicked: {
                        pageStack.push(imagePickerPage)
                    }
                }
            }
        }
    }

    Component {
        id: cameraPage
        
        Page {
            id: camPage
            allowedOrientations: Orientation.All

            Camera {
                id: camera
                captureMode: Camera.CaptureStillImage
                
                imageCapture {
                    onImageCaptured: {
                        photoPreview.source = preview
                    }
                    
                    onImageSaved: {
                        cameraHandler.saveCapture(path)
                        pageStack.pop()
                    }
                }
            }

            VideoOutput {
                source: camera
                anchors.fill: parent
                orientation: 0
            }

            Image {
                id: photoPreview
                anchors.fill: parent
                fillMode: Image.PreserveAspectFit
                visible: source != ""
            }

            IconButton {
                anchors {
                    horizontalCenter: parent.horizontalCenter
                    bottom: parent.bottom
                    bottomMargin: Theme.paddingLarge * 2
                }
                icon.source: "image://theme/icon-camera-shutter"
                onClicked: {
                    camera.imageCapture.capture()
                }
            }

            IconButton {
                anchors {
                    left: parent.left
                    bottom: parent.bottom
                    margins: Theme.paddingLarge
                }
                icon.source: "image://theme/icon-m-back"
                onClicked: pageStack.pop()
            }
        }
    }

    Component {
        id: imagePickerPage
        
        Page {
            id: pickerPage
            allowedOrientations: Orientation.All

            SilicaFlickable {
                anchors.fill: parent
                contentHeight: pickerColumn.height

                Column {
                    id: pickerColumn
                    width: parent.width
                    spacing: Theme.paddingMedium

                    PageHeader {
                        title: "Выбор изображения"
                    }

                    Label {
                        text: "Для демонстрации используйте кнопку 'Камера'\nили добавьте поддержку галереи"
                        font.pixelSize: Theme.fontSizeSmall
                        color: Theme.secondaryColor
                        wrapMode: Text.WordWrap
                        anchors {
                            left: parent.left
                            right: parent.right
                            leftMargin: Theme.horizontalPageMargin
                            rightMargin: Theme.horizontalPageMargin
                        }
                    }

                    Button {
                        text: "Загрузить тестовое изображение"
                        anchors.horizontalCenter: parent.horizontalCenter
                        onClicked: {
                            // Здесь должна быть интеграция с галереей
                            // Для демо используем заглушку
                            var testPath = "/usr/share/FruktAImetr/test_apple.jpg"
                            if (analyzer) {
                                previewImage.source = testPath
                                analyzer.analyzeImage(testPath)
                            }
                            pageStack.pop()
                        }
                    }
                }
            }
        }
    }
}
