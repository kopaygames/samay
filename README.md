# SAMAY

Стартовый каркас Minecraft Java-сети SAMAY.

## Принятые решения

- Minecraft Java Edition: **26.4** (официальный стабильный релиз на 16 декабря 2026 года).
- Java: **25**.
- Стартовая схема: локальная разработка на macOS → перенос на VPS.
- Первый проверочный сервер: Vanilla 26.4.
- Следующие сервисы: Velocity / Lobby / Creative (PlotSquared) / отдельный Vanilla.

> Этот репозиторий — исходный каркас и bootstrap-скрипты, а не уже запущенная публичная сеть.
> Для первого запуска требуется установленная Java 25, интернет и ручное принятие EULA.

## Быстрый запуск на macOS

1. Установи Java 25 (например, Temurin 25) и `jq`.
2. Открой Terminal и перейди в папку проекта.
3. Выполни:

```bash
chmod +x scripts/*.sh
./scripts/setup-macos.sh
```

4. Открой `infrastructure/vanilla/eula.txt`, прочитай Minecraft EULA и только если согласен, измени `eula=false` на `eula=true`.
5. Запусти:

```bash
./scripts/run-vanilla.sh
```

Для остановки сервера введи `stop` в консоли.

## Подключение

На том же компьютере: `localhost:25565`.

Для подключения друзей через интернет не открывай порт напрямую без понимания сетевой безопасности. На этапе локального тестирования используй localhost или защищённый туннель.

## Архитектура

- `infrastructure/vanilla` — первый чистый Vanilla-сервер.
- `infrastructure/lobby` — будущий Paper lobby backend.
- `infrastructure/creative` — будущий Paper Creative backend.
- `infrastructure/velocity` — будущий публичный вход и маршрутизация.
- `plugins` — исходники собственных плагинов.
- `database` — миграции PostgreSQL.
- `documentation` — архитектура, решения и инструкции.

## Важные правила

- Не коммить `server.jar`, миры, логи, бэкапы, пароли и токены.
- Не включай `online-mode=false` в публичной конфигурации без корректной настройки Velocity forwarding и отдельной авторизации.
- Vanilla должен оставаться без игровых плагинов и изменений механик.
- Для Creative отдельно проверяем совместимость Paper, PlotSquared и WorldEdit с выбранной версией Minecraft.
