TARGET = ru.tk.FruktAImetr

CONFIG += sailfishapp c++17

QT += quick qml multimedia

SOURCES += \
    src/main.cpp \
    src/imageanalyzer.cpp \
    src/camerahandler.cpp

HEADERS += \
    src/imageanalyzer.h \
    src/camerahandler.h

DISTFILES += \
    qml/FruktAImetr.qml \
    qml/cover/DefaultCoverPage.qml \
    qml/pages/MainPage.qml \
    qml/pages/AboutPage.qml \
    ru.tk.FruktAImetr.desktop

SAILFISHAPP_ICONS = 86x86 108x108 128x128 172x172

CONFIG += sailfishapp_i18n

TRANSLATIONS += \
    translations/ru.tk.FruktAImetr-ru.ts
