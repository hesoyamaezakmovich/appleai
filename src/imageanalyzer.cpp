#include "imageanalyzer.h"
#include <QDebug>
#include <QFile>
#include <QImageReader>
//#include <opencv2/opencv.hpp>
//#include <opencv2/imgproc.hpp>

ImageAnalyzer::ImageAnalyzer(QObject *parent)
    : QObject(parent)
    , m_result("")
    , m_confidence(0.0)
    , m_isProcessing(false)
{
}

ImageAnalyzer::~ImageAnalyzer()
{
}

bool ImageAnalyzer::initializeModel()
{
    // TODO: Загрузка модели YOLO/YOLACT
    qDebug() << "Инициализация модели нейросети...";

    // Временная заглушка - модель "загружена"
    return true;
}

void ImageAnalyzer::analyzeImage(const QString &imagePath)
{
    qDebug() << "Анализ изображения:" << imagePath;

    setIsProcessing(true);

    // Проверка существования файла
    if (!QFile::exists(imagePath)) {
        emit errorOccurred("Файл не найден: " + imagePath);
        setIsProcessing(false);
        return;
    }

    // Загрузка изображения
    QImageReader reader(imagePath);
    reader.setAutoTransform(true);
    QImage image = reader.read();

    if (image.isNull()) {
        emit errorOccurred("Не удалось загрузить изображение");
        setIsProcessing(false);
        return;
    }

    // ВРЕМЕННАЯ ЗАГЛУШКА - без OpenCV
    setResult("Хорошее яблоко");
    setConfidence(0.85);
    emit analysisCompleted(m_result, m_confidence);
    setIsProcessing(false);
}

QImage ImageAnalyzer::preprocessImage(const QImage &image)
{
    // ВРЕМЕННАЯ ЗАГЛУШКА - просто возвращаем оригинал
    return image;

    /* ЗАКОММЕНТИРОВАНО - требует OpenCV
    cv::Mat mat;
    // ... весь код OpenCV ...
    */
}

bool ImageAnalyzer::isApple(const QImage &image)
{
    // ВРЕМЕННАЯ ЗАГЛУШКА - всегда возвращаем true
    return true;

    /* ЗАКОММЕНТИРОВАНО - требует OpenCV
    cv::Mat mat(image.height(), image.width(), CV_8UC3,
               const_cast<uchar*>(image.bits()), image.bytesPerLine());
    // ... весь код OpenCV ...
    */
}

QString ImageAnalyzer::classifyApple(const QImage &image)
{
    // ВРЕМЕННАЯ ЗАГЛУШКА
    setConfidence(0.85);
    return "Хорошее яблоко";

    /* ЗАКОММЕНТИРОВАНО - требует OpenCV
    cv::Mat mat(image.height(), image.width(), CV_8UC3,
               const_cast<uchar*>(image.bits()), image.bytesPerLine());
    // ... весь код OpenCV ...
    */
}

void ImageAnalyzer::setResult(const QString &result)
{
    if (m_result != result) {
        m_result = result;
        emit resultChanged();
    }
}

void ImageAnalyzer::setConfidence(double confidence)
{
    if (qAbs(m_confidence - confidence) > 0.001) {
        m_confidence = confidence;
        emit confidenceChanged();
    }
}

void ImageAnalyzer::setIsProcessing(bool processing)
{
    if (m_isProcessing != processing) {
        m_isProcessing = processing;
        emit isProcessingChanged();
    }
}
