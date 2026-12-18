# Skill: ci-matrix

## Призначення

Налаштувати GitHub Actions, що запускає перевірений npm-конвеєр на Linux, Windows і macOS.

## Вхідні дані

- Робочі `ci.sh` і `ci.cmd` із skill `npm-pipeline`.
- `.nvmrc` з Node.js 22 або новішою мажорною версією.
- GitHub Actions у репозиторії.

Приклад входу: `.nvmrc` містить `22`, скрипти CI готові.

## Дії та очікувані файли

1. Перевір наявний `.github/workflows/ci.yml`; інтегруй потрібні налаштування, не дублюючи workflow-кроків.
2. Запускай workflow на `push` і `pull_request` для гілок `develop` і `master`.
3. Створи одну job зі стратегією `matrix.os`, яка містить рівно `ubuntu-latest`, `windows-latest`, `macos-latest`.
4. Додай кроки checkout, `actions/setup-node` із `node-version-file: .nvmrc` і кешем npm.
5. У workflow не дублюй команди збирання чи тестів: викликай лише `ci.sh` на Linux/macOS та `ci.cmd` на Windows.
6. Завантажуй `dist/hello.cjs` через `actions/upload-artifact` із назвою, що містить значення ОС матриці.

Очікуваний файл: `.github/workflows/ci.yml`. Крок setup-node читає Node із `.nvmrc`; є рівно одна job і три ОС; збирання/перевірки делеговано скриптам.

## Перевірка

- Переконайся, що тригер охоплює `push` і `pull_request` для `develop` та `master`.
- Переконайся, що `matrix.os` містить рівно `ubuntu-latest`, `windows-latest`, `macos-latest`.
- Переконайся, що обидві платформи викликають відповідний CI-скрипт і артефакт названо з ОС.
- Локально виконай відповідний скрипт CI на поточній платформі або перевір його складові окремими командами; не заявляй про проходження неперевірених платформ.

## Приклад

Вхід: `.nvmrc` із `22`, готові `ci.sh` і `ci.cmd`.

Очікування: `.github/workflows/ci.yml` запускає одну job на трьох ОС для push/PR у `develop` і `master`, зберігає npm-кеш та завантажує `dist/hello.cjs` як артефакт із назвою на кшталт `hello-ubuntu-latest`.

## Типовий сценарій помилки

Якщо workflow не може знайти `ci.sh` або `ci.cmd`, перевір наявність скриптів, шлях і права виконання `ci.sh`; збережи LF для `.sh` і CRLF для `.cmd` згідно з `.gitattributes`. Не перенось команди тестування та збирання до YAML.
