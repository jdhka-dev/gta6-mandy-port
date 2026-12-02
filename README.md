# GTA 6 — Leonida Continued (`mandy`) для Windows + RTX

Настроенная сборка на базе [`ProjectLeonida/mandy`](https://github.com/ProjectLeonida/mandy) с готовым бинарником в релизах, лаунчером запуска и фоновым монитором памяти/логов.

> [!IMPORTANT]
> Этот репозиторий **не содержит файлы игры, ключи или проприетарные библиотеки NVIDIA**. Для запуска нужна собственная легальная копия GTA VI (Xbox Series v1.0.2.1) на диске.

## Что добавлено в сборке

- **[`Play-Mandy.bat`](Play-Mandy.bat)** — портативный батник запуска (на относительных путях `%~dp0`):
  - Профиль `Series S` + `DLSS` + `FrameGen 2x` + `Fullscreen`
  - Принудительный приоритет ввода и подсказок кнопок в **`F1` → `INPUT / PROMPTS`** (`AUTO`, `MOUSE + KEYBOARD`, `DUALSENSE (PS)`, `XBOX PAD`)
  - Оптимизация под **16 ГБ ОЗУ** (`LEONIDA_WINDOWS_BAR_MB=0`, `LEONIDA_CARD_BUFFERS_MB=1024`) + усиленный `residency` резерв памяти в `leonida-gpu`
  - Анти-фриз компиляции пайплайнов в игре (`LEONIDA_PIPELINE_WAIT_MS=50`, `LEONIDA_SCREEN_WAIT_MS=200`, `LEONIDA_PIPELINE_WORKERS=4`)
  - Фикс приоритета аудио-декодера XMA (`THREAD_PRIORITY_HIGHEST` + `timeBeginPeriod(1)`) от хрипов и пропадания звука
  - Автоматический скрытый запуск [`Watch-GTA6.ps1`](Watch-GTA6.ps1) в фоне и логирование (`-Log` → `%LOCALAPPDATA%\Leonida\logs`)
- **[`Watch-GTA6.ps1`](Watch-GTA6.ps1)** — фоновый монитор ОЗУ и логов:
  - Каждые 10 секунд проверяет свободную ОЗУ и при падении ниже `3072 МБ` аккуратно сбрасывает кэш памяти у фоновых приложений (не трогая `leonida.exe` и системные процессы Windows).
  - Отслеживает ошибки в `%LOCALAPPDATA%\Leonida\logs` и `crashes.log`.
  - Автоматически завершает работу через ~20 секунд после закрытия игры.
- **[`mandy/`](mandy/README.md)** — исходники и скрипты порта (полная документация, ключи запуска и список известных проблем в [`mandy/README.md`](mandy/README.md)).

## Быстрый старт (без установки Rust и Visual Studio)

1. Скачать исходники репозитория (`Code -> Download ZIP` или `git clone`).
2. Скачать [`gta6-mandy-port-v1.0.5-win64.zip`](https://github.com/jdhka-dev/gta6-mandy-port/releases/tag/v1.0.5) из раздела **Releases** (содержит готовый `leonida.exe` с поддержкой DLSS/FrameGen) и распаковать поверх папки репозитория.
3. Запустить `mandy\d3d12\Get-NVIDIA-DLSS.cmd` один раз (скачает файлы DLSS и Streamline с GitHub NVIDIA).
4. Поместить свой дамп игры в папку `Game\` (рядом с `Play-Mandy.bat`).
5. Запустить **`Play-Mandy.bat`** (при первом запуске скомпилируются шейдеры; при желании отдельно можно запустить `Watch-GTA6.ps1`).

## Управление в игре

- **`F1`** — меню настроек (DLSS, Frame Generation, лимит FPS, управление и т.д.)
- **`F3`** — панель статистики и FPS
- **`F4`** — трейнер

## Credits & License

- Основано на [`ProjectLeonida/mandy`](https://github.com/ProjectLeonida/mandy) и [`VIctory`](https://github.com/Marvisak/VIctory).
- Распространяется под лицензией **GNU GPL v3.0** — см. [`LICENSE`](LICENSE).
