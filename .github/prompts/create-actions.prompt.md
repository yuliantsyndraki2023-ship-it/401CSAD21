---
description: Створити GitHub Actions matrix за skill ci-matrix.
---

# create-actions

## Передумови

`create-project` і `create-build` завершені; існують `.nvmrc`, `ci.sh`, `ci.cmd`, а CI-скрипти перевірено.

## Дії

Застосуй `.github/skills/ci-matrix/SKILL.md`. Створи або акуратно доповни `.github/workflows/ci.yml`, не дублюй workflow-кроки. YAML має лише викликати скрипти для збирання/тестів, а не повторювати їхні команди.

## Очікувані файли

`.github/workflows/ci.yml` із тригерами `push` і `pull_request` для `develop` та `master`, однією job, матрицею рівно з трьох ОС і `fail-fast: false`, checkout/setup-node з `.nvmrc` та npm-кешем, викликом CI-скрипту для ОС і завантаженням `dist/hello.cjs` з назвою, що містить ОС. Використовуй `actions/checkout@v5`, `actions/setup-node@v6` і `actions/upload-artifact@v6` (Node.js 24-сумісні major-версії).

## Перевірки

Перевір структуру workflow та точний склад `matrix.os`. На Windows запускається `ci.cmd`, на Linux/macOS — лише `bash ci.sh` (ніколи `./ci.sh`, оскільки executable bit може бути відсутнім після створення файла на Windows). Переконайся, що `fail-fast: false` і action majors саме `checkout@v5`, `setup-node@v6`, `upload-artifact@v6`. Перевірка поточної платформи не є доказом успішності інших runner-ів.
Для локальної перевірки Windows CI-скрипту виконай окрему команду `cmd.exe /d /c '.\ci.cmd'`.

## Повідомлення про помилку

`Помилка етапу create-actions: workflow не відповідає вимозі <назва вимоги>. Причина: <фактичний текст помилки>. Виправте зазначену причину та повторіть етап.`

Якщо середовище відхилило команду, зупинись і назви команду для ручного запуску.
