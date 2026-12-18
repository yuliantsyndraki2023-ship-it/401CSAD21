---
description: Додати npm, Jest, збирання та CI-скрипти за skill npm-pipeline.
---

# create-build

## Передумови

Каркас `hello` створено командою `create-project`; Node.js 22+ і npm доступні.

## Дії

Застосуй `.github/skills/npm-pipeline/SKILL.md`. Використовуй точну версію Jest, інтегруй скрипти package.json без дублікатів і збережи lockfile узгодженим. Не перезаписуй сумісні налаштування. Перевірки виконуй окремими командами.

## Очікувані файли

`package.json`, `package-lock.json`, `jest.config.js`, `tests/calc.spec.js`, `tests/greeting.spec.js`, `tools/pack.js`, `ci.sh`, `ci.cmd`.

## Перевірки

Окремо виконай `npm ci`, `npm test`, `npm run build`, `node dist/hello.cjs`. Переконайся, що Jest пройшов із рядковим покриттям 100% для `src/calc.js` і `src/greeting.js`, а артефакт друкує `Hello World`.
На Windows повний CI-скрипт запускай окремою командою `cmd.exe /d /c '.\ci.cmd'`.

## Повідомлення про помилку

`Помилка етапу create-build: <npm ci|npm test|npm run build|запуск артефакту> завершився помилкою. Причина: <фактичний текст помилки>. Виправте зазначену причину та повторіть етап.`

Якщо середовище відхилило команду, зупинись і назви команду для ручного запуску.
