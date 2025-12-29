#include "imageprovider.h"
#include <icecream.hpp>
ImageProvider::ImageProvider()
    : QQuickImageProvider(QQuickImageProvider::Image)
{


}

QImage ImageProvider::requestImage(const QString &id, QSize *size, const QSize &requestedSize)
{
    QMutexLocker locked(&mutex);
    if(currentImage.isNull()) return QImage(640, 480, QImage::Format_RGB32);
    return currentImage;
}

void ImageProvider::updateImage(const QImage &image)
{
    QMutexLocker locker(&mutex);
    currentImage = image;
}




