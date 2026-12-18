# Skill: npm-pipeline

## Призначення

Додати до `hello` відтворюване npm-збирання і перевірку на Jest. Використовуй CommonJS та точну (не діапазонну) версію Jest.

## Вхідні дані

- Каркас із `node-skeleton`.
- Назва пакета (у цьому проєкті `hello`).
- Доступні Node.js 22+ і npm.

Приклад входу: проєкт `hello`, Node `22`, Jest як devDependency з точною версією, вибраною через `npm install --save-dev --save-exact jest@<version>`.

## Дії та очікувані файли

1. Перевір `package.json` і `package-lock.json`. Збережи сумісні поля, не дублюй скрипти; генеруй lockfile встановленою npm і забезпеч, щоб `npm ci` працював.
2. Налаштуй `package.json` для CommonJS і додай скрипти без дублювання: `build: node tools/pack.js`, `test: jest --coverage`, `start: node dist/hello.cjs`.
3. Додай Jest як devDependency із точною версією (без `^` чи `~`) і збережи узгоджений `package-lock.json`.
4. Створи `jest.config.js`: `testMatch` для `*.spec.js`, збір покриття з `src/calc.js` і `src/greeting.js`, `coverageThreshold.global.lines` дорівнює `100`.
5. Створи `tests/calc.spec.js` із тестом `BasicAddition` для `add(a, b)` і `tests/greeting.spec.js` для `greet()`. Тести мають забезпечити 100% рядкового покриття обох модулів.
6. Створи `tools/pack.js`, який створює каталог `dist/` за потреби та формує один самодостатній `dist/hello.cjs` з усім потрібним кодом. Артефакт починається з `#!/usr/bin/env node` і при запуску друкує `Hello World`; не покладайся на `src/` або сторонні пакети під час запуску артефакту.
7. Створи `ci.sh` та `ci.cmd`. Кожен скрипт послідовно запускає `npm ci`, `npm test`, `npm run build`, запускає `node dist/hello.cjs` і порівнює весь вивід із `Hello World`. Будь-яка помилка або невідповідність має завершувати скрипт ненульовим кодом. Для `ci.sh` використовуй сумісну POSIX-оболонку та `set -eu`; для `ci.cmd` перевіряй код завершення кожної команди. Не додавай конвеєри або цикли.
8. Переконайся, що `.gitignore` виключає `node_modules/`, `dist/` і `coverage/`.

## Перевірка

Окремими командами виконай `npm ci`, `npm test`, `npm run build`, `node dist/hello.cjs`. Тести мають пройти з 100% покриттям рядків для `src/calc.js` і `src/greeting.js`; артефакт має вивести точно `Hello World`.
На Windows додатково перевір увесь CI-скрипт окремою командою `cmd.exe /d /c '.\ci.cmd'`.

Очікувані файли: `package.json`, `package-lock.json`, `jest.config.js`, `tests/calc.spec.js`, `tests/greeting.spec.js`, `tools/pack.js`, `ci.sh`, `ci.cmd`.

## Приклад

Вхід: готовий каркас `hello`, Node `22`.

Очікування: `npm ci` відновлює pinned devDependency Jest; `npm test` виконує `*.spec.js` і проходить 100% поріг рядків; `npm run build` створює самодостатній `dist/hello.cjs`; його запуск друкує `Hello World`.

## Типовий сценарій помилки

Якщо `npm ci` повідомляє про неузгодженість lockfile, не редагуй його вручну: узгодь `package.json` і повторно згенеруй lockfile підтримуваною локальною npm, потім повтори `npm ci`. Якщо покриття нижче 100%, додай відсутню перевірку поведінки у відповідний spec і виправ код, а не знижуй поріг.
