#ifndef CAMERAHANDLER_H
#define CAMERAHANDLER_H

#include <QObject>
#include <QString>

/**
 * @brief Класс для работы с камерой устройства
 */
class CameraHandler : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString lastCapturedImage READ lastCapturedImage NOTIFY lastCapturedImageChanged)

public:
    explicit CameraHandler(QObject *parent = nullptr);
    ~CameraHandler();

    QString lastCapturedImage() const { return m_lastCapturedImage; }

    /**
     * @brief Сохраняет захваченное изображение
     * @param imagePath Путь к изображению
     */
    Q_INVOKABLE void saveCapture(const QString &imagePath);

signals:
    void lastCapturedImageChanged();
    void imageCaptured(const QString &imagePath);
    void errorOccurred(const QString &error);

private:
    QString m_lastCapturedImage;
    
    void setLastCapturedImage(const QString &path);
};

#endif // CAMERAHANDLER_H
