# Використання агента

## Передумови

- Git-репозиторій із гілкою `develop`.
- GitHub Copilot CLI, доступний як команда `copilot`.
- Node.js 22 LTS або новіший і npm.
- Для повного запуску потрібне мережеве з'єднання для `npm ci`.

Агент створює проєкт у поточному репозиторії. Перейдіть до його кореня перед запуском. Команда `init` створює програмні файли `hello`; не запускайте її, якщо на цьому етапі потрібне лише налаштування агента.

## Запуск агента на Windows PowerShell

Із кореня репозиторію:

```powershell
copilot --agent node-release
```

У відкритій сесії Copilot запустіть custom prompt:

```text
/init
```

Щоб виконати лише один етап, використайте відповідний prompt: `/git-init`, `/create-project`, `/create-build`, `/create-actions` або `/check`. Вихід із Copilot CLI — `/exit`.

Переконайтеся, що Node/npm доступні:

```powershell
node --version
npm --version
git status --short --branch
```

## Запуск агента з Git Bash

```bash
copilot --agent node-release
```

У сесії введіть `/init`. Для перевірки інструментів:

```bash
node --version
npm --version
git status --short --branch
```

## Локальна перевірка створеного проєкту у PowerShell

Команди запускайте окремо з кореня `hello`:

```powershell
npm ci
npm test
npm run build
node dist/hello.cjs
```

Остання команда має надрукувати точно `Hello World`. `npm test` має пройти з 100% рядковим покриттям для `src/calc.js` і `src/greeting.js`.

## Локальна перевірка з Git Bash

```bash
npm ci
npm test
npm run build
node dist/hello.cjs
```

Для перевірки всього конвеєра однією платформною командою використовуйте `./ci.sh` у Git Bash. У Windows (PowerShell або cmd.exe) запускайте окрему команду `cmd.exe /d /c '.\ci.cmd'`. CI-скрипт сам виконує встановлення, тести, збирання та перевірку виводу; для діагностики наведені вище окремі команди.
