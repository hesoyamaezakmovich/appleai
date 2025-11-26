#include "camerahandler.h"
#include <QDebug>
#include <QFile>
#include <QStandardPaths>
#include <QDir>

CameraHandler::CameraHandler(QObject *parent)
    : QObject(parent)
    , m_lastCapturedImage("")
{
}

CameraHandler::~CameraHandler()
{
}

void CameraHandler::saveCapture(const QString &imagePath)
{
    qDebug() << "Сохранение снимка:" << imagePath;
    
    if (imagePath.isEmpty()) {
        emit errorOccurred("Путь к изображению пуст");
        return;
    }
    
    // Проверка существования файла
    if (!QFile::exists(imagePath)) {
        emit errorOccurred("Файл не найден: " + imagePath);
        return;
    }
    
    // Создание директории для сохранения, если нужно
    QString picturesPath = QStandardPaths::writableLocation(QStandardPaths::PicturesLocation);
    QDir picturesDir(picturesPath);
    
    if (!picturesDir.exists("FruktAImetr")) {
        picturesDir.mkdir("FruktAImetr");
    }
    
    setLastCapturedImage(imagePath);
    emit imageCaptured(imagePath);
}

void CameraHandler::setLastCapturedImage(const QString &path)
{
    if (m_lastCapturedImage != path) {
        m_lastCapturedImage = path;
        emit lastCapturedImageChanged();
    }
}
