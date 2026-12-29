## dhh-shell

Минималистичная оболочка поверх Hyprland на Quickshell (QML). Сделал для себя, потому что нравится тайлинг Hyprland, но надоело каждый раз лезть в текстовые конфиги ради отступов, шрифтов и цветов - здесь всё крутится в обычном окне настроек и пишется в один JSON.
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/a13cf088-5dfb-443b-ac38-042abc83940a" />
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/48fd44fe-5758-44af-83cc-246c6739d5cc" />
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/2fb07584-1980-45f4-8c36-4ee8ffb7ea41" />
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/096450cf-2d95-4c6e-9d7b-16b94fdf8a6f" />

## Что умеет

• Панель (сверху или снизу): воркспейсы Hyprland, кнопка лаунчера, часы, громкость (клик - mute, колесо - шаг 5%), сеть (Wi-Fi / Ethernet / Offline) и батарея, которая сама прячется на десктопе.
• Лаунчер приложений: тянет список из DesktopEntries и заменяет wofi --show drun. Открывается кнопкой с панели или хоткеем через IpcHandler.
<img width="573" height="584" alt="image" src="https://github.com/user-attachments/assets/8465fd83-dbca-4a9d-8a52-8f6b0676c184" />

• Окно настроек:
	• Внешний вид: gaps_in, gaps_out, border_size, скругление, blur, акцентный цвет (hex или палитра) и шрифт.
	• Панель: высота, положение, прозрачность и скрытие лишних модулей.
	• Пресеты: 3 готовые темы в один клик и сброс к дефолту.
• Без правки основного конфига: состояние хранится в settings.json, а наружу генерируется отдельный theme.conf - ваш hyprland.conf никто не перезаписывает.

## Как устроено

• settings.json - все настройки темы, панели и модулей.
• ui/ - QML-компоненты (Bar.qml, Launcher.qml, окно настроек) без прямых вызовов shell-команд.
• services/ - работа с settings.json, применение настроек в Hyprland и опрос системы (SystemStatus.qml).

Зависимости

• Hyprland (с классическим hyprland.conf)
• Quickshell
• wpctl или pactl (громкость)
• nmcli (сеть)

## Установка и запуск

1. Склонируйте репозиторий в папку конфигов Quickshell:
```
git clone https://github.com/vlenya111-commits/dhh-shell.git ~/.config/quickshell/dhh-shell
```
3. Подключите генерируемый файл темы в ~/.config/hypr/hyprland.conf:
```
source = ~/.config/quickshell/dhh-shell/theme.conf
```
4. При желании повесьте встроенный лаунчер на хоткей вместо wofi через quickshell ipc call.
5. Запустите оболочку внутри живой сессии Hyprland:
```
quickshell -p ~/.config/quickshell/dhh-shell
```
Вложенный запуск внутри GNOME (Mutter) не заведётся - нужен композитор с поддержкой wlr-layer-shell.

## В планах

• Нижний док с приложениями и лаунчером.

• Больше деталей в виджетах и гибкая настройка под себя.

• Установчик

• Улучшить анимации (сейчас они сырые и условные)

## Статус

## Экспериментальный пет-проект в активной разработке: пишу руками в паре с ИИ-агентом, а также вы будете встречатся с багами по скольку это раняя версия проекта
