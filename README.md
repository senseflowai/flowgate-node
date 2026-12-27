# Flowgate Node

Контейнер для подключения локального HTTP API Flowgate через исходящее защищённое соединение с сервером. Входящие порты не нужны. Поддерживаются Linux amd64 и arm64, в том числе Linux-контейнеры Docker Desktop на macOS и Windows.

## Быстрый запуск

Войдите в [кабинет](https://console.senseflowai.com/) через Google и создайте ноду. Скопируйте одноразовый токен, затем запустите в терминале или PowerShell

```sh
docker run --rm -it -v fg-demo:/data console.senseflowai.com/flowgate-node:0.1.0
```

Вставьте токен в скрытое приглашение. На других запусках с тем же томом приложение уже знает устройство. Команда из карточки ноды подставит отдельное имя тома для вашего slug. Разрешите исходящий HTTPS и WSS на порт 443. Адрес API и ключи доступа доступны в кабинете.

## В фоновом режиме

Если регистрируете новую установку, выполните первую команду и укажите одноразовый токен. Для уже зарегистрированного тома сразу выполните вторую команду.

```sh
docker run --rm -it -v fg-demo:/data console.senseflowai.com/flowgate-node:0.1.0 enroll
docker run -d --name fg-demo --restart unless-stopped -v fg-demo:/data console.senseflowai.com/flowgate-node:0.1.0 run
```

Смотрите статус через `docker logs fg-demo`. Для остановки используйте `docker stop fg-demo`. Храните том в секрете. Для переноса на другое устройство получите новое приглашение в кабинете.

## Установка из GitHub Releases

В [выпуске v0.1.0](https://github.com/senseflowai/flowgate-node/releases/tag/v0.1.0) выберите `flowgate-node-amd64.tar.gz` для Intel или AMD, `flowgate-node-arm64.tar.gz` для Apple Silicon и других компьютеров ARM64. Сверьте SHA-256 с `SHA256SUMS`. Загрузите архив в Docker. Пример для Intel или AMD

```sh
docker load -i flowgate-node-amd64.tar.gz
docker run --pull=never --rm -it -v fg-demo:/data ghcr.io/senseflowai/flowgate-node:0.1.0-amd64
```

Для ARM64 замените `amd64` на `arm64` в обеих строках. Установка из архива работает без авторизации в реестре.

## Устройство выпуска

Контейнер запускается с UID 65532, без оболочки и привилегий. Каталог `/data` хранит регистрацию. Встроенный тестовый API обслуживает только разрешённые маршруты. В репозитории хранятся инструкции, Dockerfile и сценарий упаковки готовых бинарников. `build.sh` ожидает `bin/flowgate-node-amd64` и `bin/flowgate-node-arm64` от сборки Rust. При выпуске GitHub Actions проверяет архивы и публикует многоархитектурный образ в GHCR.
