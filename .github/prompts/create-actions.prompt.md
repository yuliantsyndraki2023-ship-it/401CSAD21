---
description: Створити GitHub Actions matrix за skill ci-matrix.
---

# create-actions

## Передумови

`create-project` і `create-build` завершені; існують `.nvmrc`, `ci.sh`, `ci.cmd`, а CI-скрипти перевірено.

## Дії

Застосуй `.github/skills/ci-matrix/SKILL.md`. Створи або акуратно доповни `.github/workflows/ci.yml`, не дублюй workflow-кроки. YAML має лише викликати скрипти для збирання/тестів, а не повторювати їхні команди.

## Очікувані файли

`.github/workflows/ci.yml` із тригерами `push` і `pull_request` для `develop` та `master`, однією job, матрицею рівно з трьох ОС, checkout, setup-node з `.nvmrc` і npm-кешем, викликом CI-скрипту для ОС та завантаженням `dist/hello.cjs` з назвою, що містить ОС.

## Перевірки

Перевір структуру workflow та точний склад `matrix.os`. На Windows запускається `ci.cmd`, на Linux/macOS — `ci.sh`. Перевірка поточної платформи не є доказом успішності інших runner-ів.

## Повідомлення про помилку

`Помилка етапу create-actions: workflow не відповідає вимозі <назва вимоги>. Причина: <фактичний текст помилки>. Виправте зазначену причину та повторіть етап.`

Якщо середовище відхилило команду, зупинись і назви команду для ручного запуску.
