# GTA 6 — Порт Leonida Continued (mandy) для Windows + RTX 4070

Настроенная сборка на базе [`ProjectLeonida/mandy`](https://github.com/ProjectLeonida/mandy) с готовым батником запуска и монитором ОЗУ/логов.

## Что включено

- **`Play-Mandy.bat`** — запуск игры с преднастроенными параметрами:
  - Профиль `Series S` + `DLSS` + `FrameGen 2x` + `Fullscreen`
  - Принудительный геймпад Xbox (`LEONIDA_CONTROLS=gamepad`, `LEONIDA_PROMPTS=xbox`)
  - Оптимизация под 16 ГБ ОЗУ (`LEONIDA_WINDOWS_BAR_MB=0`, `LEONIDA_CARD_BUFFERS_MB=1024`)
  - Включённое логирование (`-Log` → `%LOCALAPPDATA%\Leonida\logs`)
- **`Watch-GTA6.ps1`** — фоновый монитор памяти и логов:
  - Каждые 10 секунд проверяет свободную ОЗУ и при падении ниже 3072 МБ аккуратно сбрасывает кэш памяти у фоновых приложений (не трогая `leonida.exe` и системные процессы Windows).
  - Отслеживает ошибки в `%LOCALAPPDATA%\Leonida\logs` и `crashes.log`.
- **`mandy/`** — исходники и скрипты порта.

## Первый запуск на новом ПК

1. Установить **Rust** (`rustup`), **Visual Studio 2022 Build Tools** (*Desktop development with C++*) и (опционально) **Python 3.12+**.
2. Один раз скачать файлы NVIDIA DLSS и Streamline: запустить `mandy\d3d12\Get-NVIDIA-DLSS.cmd`.
3. Поместить свой дамп игры в папку `Game\` (рядом с `Play-Mandy.bat`).
4. Запустить **`Play-Mandy.bat`** (при первом запуске соберётся `leonida.exe` и скомпилируются шейдеры).
