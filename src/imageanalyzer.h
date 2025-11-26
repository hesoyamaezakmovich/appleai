#ifndef IMAGEANALYZER_H
#define IMAGEANALYZER_H

#include <QObject>
#include <QImage>
#include <QString>
#include <QVariantMap>

/**
 * @brief Класс для анализа изображений яблок с помощью нейросети
 */
class ImageAnalyzer : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString result READ result NOTIFY resultChanged)
    Q_PROPERTY(double confidence READ confidence NOTIFY confidenceChanged)
    Q_PROPERTY(bool isProcessing READ isProcessing NOTIFY isProcessingChanged)

public:
    explicit ImageAnalyzer(QObject *parent = nullptr);
    ~ImageAnalyzer();

    QString result() const { return m_result; }
    double confidence() const { return m_confidence; }
    bool isProcessing() const { return m_isProcessing; }

    /**
     * @brief Анализирует изображение и определяет качество яблока
     * @param imagePath Путь к изображению
     */
    Q_INVOKABLE void analyzeImage(const QString &imagePath);

    /**
     * @brief Инициализирует модель нейросети
     * @return true в случае успеха
     */
    Q_INVOKABLE bool initializeModel();

signals:
    void resultChanged();
    void confidenceChanged();
    void isProcessingChanged();
    void analysisCompleted(const QString &result, double confidence);
    void errorOccurred(const QString &error);

private:
    QString m_result;
    double m_confidence;
    bool m_isProcessing;

    // Временная реализация - заглушка для классификации
    QString classifyApple(const QImage &image);
    
    // Предобработка изображения
    QImage preprocessImage(const QImage &image);
    
    // Проверка, является ли объект яблоком
    bool isApple(const QImage &image);
    
    void setResult(const QString &result);
    void setConfidence(double confidence);
    void setIsProcessing(bool processing);
};

#endif // IMAGEANALYZER_H
