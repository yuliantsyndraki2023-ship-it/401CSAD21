# Архітектура агента Node.js Release Engineer

## Які проблеми вирішує агент

Агент автоматизує підготовку типового навчального Node.js-проєкту `hello`: створює узгоджений CommonJS-каркас, відтворюване встановлення залежностей через `npm ci`, тести Jest із повним рядковим покриттям, самодостатній виконуваний артефакт і CI для трьох операційних систем. Окремі кроки можна запускати повторно без дублювання правил `.gitignore`, npm scripts і workflow-кроків.

Агент не встановлює пакети глобально, не видаляє файлів, не змінює захист гілок та не обходить відхилення команд середовищем. Перевірки виконуються прозорими окремими командами.

## Skills

| Skill | Відповідальність | Вхід → результат |
|---|---|---|
| `node-skeleton` | Каталоги, вихідні CommonJS-модулі, `.nvmrc`, README, правила Git | Назва проєкту й версія Node → каркас, CLI друкує `Hello World` |
| `npm-pipeline` | package.json/lockfile, Jest, packer, CI-скрипти | Каркас і Node/npm → тести, покриття, `dist/hello.cjs`, `ci.sh`/`ci.cmd` |
| `ci-matrix` | GitHub Actions для Linux, Windows, macOS | `.nvmrc` і CI-скрипти → workflow з матрицею та артефактами |

Кожен skill описує передумови, очікувані файли, приклад входу, перевірки та типовий спосіб усунення помилки.

## Commands і передавання даних

| Команда | Призначення | Дані, що передаються |
|---|---|---|
| `git-init` | Перевіряє репозиторій і готує `.gitignore` | Корінь репозиторію → Git-статус і базові правила ігнорування |
| `create-project` | Запускає `node-skeleton` | `hello`, Node `22` → каркас і CLI |
| `create-build` | Запускає `npm-pipeline` | Каркас → npm manifest/lockfile, тести, packer, CI-скрипти |
| `create-actions` | Запускає `ci-matrix` | `.nvmrc`, `ci.sh`, `ci.cmd` → workflow |
| `check` | Перевіряє весь результат без змін | Усі створені файли → результати перевірок і Git-статус |
| `init` | Оркеструє попередні команди | Назва `hello`, Node `22` → повний результат і звіт |

Оркестратор виконує етапи послідовно: `git-init` → `create-project` → `create-build` → `create-actions` → `check`. У разі першої помилки зупиняється, повідомляє назву етапу й фактичну причину та не запускає наступні кроки. Відхилену середовищем команду не обходить; вказує користувачу, що запустити вручну.

## Відповідність файлів ролям

| Файл/шлях | Роль |
|---|---|
| `.github/agents/node-release.agent.md` | Manifest ролі, меж, skills, commands і критеріїв завершення |
| `.github/skills/node-skeleton/SKILL.md` | Специфікація каркаса Node.js |
| `.github/skills/npm-pipeline/SKILL.md` | Специфікація npm/Jest/build/CI scripts |
| `.github/skills/ci-matrix/SKILL.md` | Специфікація GitHub Actions matrix |
| `.github/prompts/git-init.prompt.md` | Перевірка репозиторію та `.gitignore` |
| `.github/prompts/create-project.prompt.md` | Команда побудови каркаса |
| `.github/prompts/create-build.prompt.md` | Команда побудови npm-конвеєра |
| `.github/prompts/create-actions.prompt.md` | Команда налаштування GitHub Actions |
| `.github/prompts/check.prompt.md` | Перевірка без змін |
| `.github/prompts/init.prompt.md` | Послідовний оркестратор |
| `docs/architecture.md` | Опис компонентів і передачі даних |
| `docs/usage.md` | Запуск агента й локальні команди Windows |
| `docs/ai-log.md` | Журнал запиту, файлів і рішень |
| `README.md` | Навчальна інформація про студента й використання агента |

Самі skills/commands задають майбутні файли `hello`; цей крок їх не створює.
