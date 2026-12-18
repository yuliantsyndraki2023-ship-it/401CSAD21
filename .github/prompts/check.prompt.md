---
description: Перевірити структуру проєкту, тести, артефакт, workflow і Git без змін.
---

# check

## Передумови

Каркас, npm-конвеєр і workflow уже створено. Ця команда нічого не змінює: не створюй і не редагуй файли, не встановлюй залежності та не виправляй помилки автоматично.

## Дії та очікувані файли

Перевір наявність очікуваних файлів: `src/greeting.js`, `src/calc.js`, `src/cli.js`, `tests/calc.spec.js`, `tests/greeting.spec.js`, `tools/pack.js`, `docs/`, `package.json`, `package-lock.json`, `jest.config.js`, `.nvmrc`, `README.md`, `.gitignore`, `.gitattributes`, `ci.sh`, `ci.cmd`, `.github/workflows/ci.yml`.

## Перевірки

Виконай перевірки окремими командами (без конвеєрів і циклів):

1. Переглянь `package.json`: CommonJS, Jest як pinned devDependency без `^`/`~`, scripts `build: node tools/pack.js`, `test: jest --coverage`, `start: node dist/hello.cjs`. Переконайся, що Jest config шукає `*.spec.js`, збирає покриття `src/calc.js` і `src/greeting.js` та вимагає 100% рядків.
2. Виконай `npm test`; перевір тести й поріг покриття.
3. Виконай `npm run build`, потім `node dist/hello.cjs`; вивід має бути точно `Hello World`, а файл має починатися з `#!/usr/bin/env node`.
4. Переглянь workflow: `push` і `pull_request` на `develop`/`master`, одна job, `matrix.os` містить рівно `ubuntu-latest`, `windows-latest`, `macos-latest`; `setup-node` використовує `.nvmrc` і кеш npm; CI викликається скриптами, артефакт названо з ОС.
5. Виконай `git ls-files` і переконайся, що `dist/`, `coverage/`, `node_modules/` не відстежуються. Перевір staged/відстежувані файли на випадкове потрапляння секретів чи токенів, не виводячи їхні значення. Не друкуй секрети у звіті.
6. Виконай `git status --short --branch` і покажи статус.

## Повідомлення про помилку

На першій невдалій перевірці зупинись і виведи: `Помилка етапу check: <назва перевірки>. Причина: <фактичний текст помилки>. Перевірка нічого не змінювала.`

Якщо середовище відхилило команду, припини перевірку та повідом точну команду для ручного запуску; не обходь відмову.
