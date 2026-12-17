# SAMAY

Стартовый каркас Minecraft Java-сети SAMAY.

## Принятые решения

- Minecraft Java Edition: **26.4** — стабильный релиз на 17 декабря 2026 года.
- Java: **25**.
- Основная среда разработки и локального запуска: **Windows 10/11**.
- Развёртывание: сначала локально на Windows, затем перенос на VPS.
- Первый проверочный сервер: чистый Vanilla 26.4.
- Следующие сервисы: Velocity / Lobby / Creative (PlotSquared) / отдельный Vanilla.

> Этот репозиторий — исходный каркас и bootstrap-скрипты, а не уже запущенная публичная сеть.
> Для первого запуска требуется Java 25+, интернет и ручное принятие Minecraft EULA.

## Быстрый запуск на Windows

1. Установи 64-битную Java 25 (JDK). Можно использовать Eclipse Temurin или другой совместимый дистрибутив.
2. Убедись, что команда `java -version` работает в PowerShell.
3. Скачай или клонируй репозиторий SAMAY.
4. Открой PowerShell в корневой папке проекта и выполни:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\scripts\setup-windows.ps1
```

5. Открой `infrastructure\vanilla\eula.txt`, прочитай Minecraft EULA и только если согласен, измени `eula=false` на `eula=true`.
6. Запусти сервер:

```powershell
.\scripts\run-vanilla.ps1
```

Для остановки сервера введи `stop` в окне PowerShell.

## Подключение

На том же компьютере: `localhost:25565`.

Пока мы тестируем локально, не открывай порт роутера в интернет. Публичный доступ настроим отдельно после установки прокси и защиты backend-серверов.

## Архитектура

- `infrastructure\vanilla` — первый чистый Vanilla-сервер.
- `infrastructure\lobby` — будущий Paper lobby backend.
- `infrastructure\creative` — будущий Paper Creative backend.
- `infrastructure\velocity` — будущий публичный вход и маршрутизация.
- `plugins` — исходники собственных плагинов.
- `database` — миграции PostgreSQL.
- `documentation` — архитектура, решения и инструкции.

## Важные правила

- Не коммить `server.jar`, миры, логи, бэкапы, пароли и токены.
- Не включай `online-mode=false` в публичной конфигурации без корректной настройки Velocity forwarding и отдельной авторизации.
- Vanilla должен оставаться без игровых плагинов и изменений механик.
- Для Creative отдельно проверяем совместимость Paper, PlotSquared и WorldEdit с выбранной версией Minecraft.
