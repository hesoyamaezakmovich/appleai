# ФруктAIметр для Aurora OS

## Открытие проекта в Aurora IDE

1. Запустите Aurora IDE (Qt Creator)
2. Выберите **File → Open File or Project**
3. Найдите и откройте файл **ru.tk.FruktAImetr.pro**
4. Выберите нужный Kit (Aurora SDK)
5. Нажмите **Configure Project**

## Структура проекта

```
ru.tk.FruktAImetr/
├── ru.tk.FruktAImetr.pro      # Файл проекта Qt
├── src/                        # Исходный код C++
│   ├── main.cpp
│   ├── imageanalyzer.h/cpp
│   └── camerahandler.h/cpp
├── qml/                        # QML интерфейс
│   ├── FruktAImetr.qml
│   ├── pages/
│   │   ├── MainPage.qml
│   │   └── AboutPage.qml
│   └── cover/
│       └── DefaultCoverPage.qml
├── rpm/                        # RPM спецификация
│   └── ru.tk.FruktAImetr.spec
├── icons/                      # Иконки (нужно добавить!)
├── translations/               # Переводы
└── ru.tk.FruktAImetr.desktop  # Desktop entry
```

## Сборка

### В Aurora IDE:
1. Build → Build Project (Ctrl+B)
2. Run → Run (Ctrl+R)

### Из командной строки:
```bash
qmake ru.tk.FruktAImetr.pro
make
```

## Что нужно доделать

### Обязательно:
- [ ] Добавить иконки в `icons/` (86x86, 108x108, 128x128, 172x172)
- [ ] Обновить AUTHORS.md с именами команды
- [ ] Протестировать на устройстве/эмуляторе

### Желательно:
- [ ] Интегрировать YOLO11 для повышения точности
- [ ] Добавить реальную галерею (сейчас заглушка)
- [ ] Реализовать on-device обучение (MLPack)

## Зависимости

Проект требует:
- Qt 5.6+
- Sailfish Silica
- Qt Multimedia
- OpenCV 4.x

Зависимости должны быть установлены в Aurora SDK.

## Известные проблемы

- Галерея работает через заглушку
- Нет реальных иконок (используются стандартные)
- Эвристический анализ дает ~70% точности (нужна интеграция YOLO)

## Документация

Полная документация доступна в:
- `README.md` - основное описание
- `AUTHORS.md` - авторы проекта
- `LICENSE` - лицензия BSD-3-Clause

Дополнительные гайды в архиве проекта:
- `DEPLOYMENT.md` - развертывание
- `PRESENTATION.md` - презентация для хакатона
- `ROADMAP.md` - план развития

## Поддержка

При возникновении проблем:
1. Проверьте, что все зависимости установлены
2. Убедитесь, что выбран правильный Aurora SDK Kit
3. Проверьте наличие OpenCV в SDK

## Лицензия

BSD-3-Clause - см. файл LICENSE

---

**Удачи на хакатоне! 🚀**
