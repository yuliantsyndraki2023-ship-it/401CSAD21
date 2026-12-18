# Журнал роботи з AI

## Запит

Створити в репозиторії 401CSAD21 на гілці `develop` лише AI-агента GitHub Copilot у ролі release-інженера Node.js: manifest, три skills, шість prompt-команд і документацію українською. Цільовий проєкт `hello` має бути описаний як JavaScript/CommonJS для Node.js 22+, npm scripts і Jest із 100% рядкового покриття, самодостатнім CLI-артефактом і CI matrix для Ubuntu, Windows та macOS. Код програми, `package.json` і тести на цьому кроці не створювати; їх створить команда `init`.

## Що створено

- Manifest агента `.github/agents/node-release.agent.md`.
- Skills `node-skeleton`, `npm-pipeline`, `ci-matrix`.
- Commands `git-init`, `create-project`, `create-build`, `create-actions`, `check`, `init` у `.github/prompts/`.
- Документацію `docs/architecture.md`, `docs/usage.md`, цей журнал `docs/ai-log.md` і кореневий `README.md`.

## Ухвалені рішення

- Для команд використано Markdown prompt-файли з YAML front matter у `.github/prompts/`; агент посилається на skills окремими шляхами.
- Повторне виконання має бути ідемпотентним: наявні сумісні файли зберігаються, правила й workflow-кроки не дублюються.
- `init` має суворий порядок етапів і зупиняється на першій помилці.
- Workflow викликає CI-скрипти, а не дублює команди тестування/збирання у YAML.
- Поточний крок створює лише опис агента й документацію. Вихідний код, package-файли, тести, CI workflow і скрипти цільового проєкту створюватиме агент пізніше.

## Інцидент попереднього запуску init

- **Помилка:** етап `create-project` зупинився, бо середовище відхилило `New-Item -ItemType Directory -Force tests, tools | Select-Object Name`.
- **Причина:** спроба окремо створити каталоги використала недозволені командлет і конвеєр. Каталоги створюються автоматично під час запису першого файла інструментом редагування; перевірки мають бути простими окремими командами без `|`.
- **Виправлення:** уточнено правила в manifest агента, skill `node-skeleton` та prompt `create-project`: не використовувати `New-Item`, `mkdir` чи конвеєри для перевірок, а каталоги створювати лише опосередковано першим записом файла.

## Інцидент першого запуску GitHub Actions

- **Помилка:** крок Ubuntu завершився з `./ci.sh: Permission denied` та кодом 126; помилка одного runner-а скасувала Windows і macOS. Лог також попередив, що checkout, setup-node та upload-artifact використовують Node.js 20, який застарів.
- **Причина:** `./ci.sh` потребує executable bit у Git, якого файл, створений на Windows, може не мати; matrix-стратегія не вимкнула `fail-fast`. Старі action majors виконувалися на Node.js 20.
- **Виправлення:** Linux/macOS запускають скрипт як `bash ci.sh`, Windows і далі використовує `ci.cmd`; додано `strategy.fail-fast: false`; workflow оновлено на `actions/checkout@v5`, `actions/setup-node@v6`, `actions/upload-artifact@v6`. Skill `ci-matrix`, prompt `create-actions` і prompt `check` оновлено з цими правилами.
- **Перевірка версій:** перевірено `action.yml` у тегах `actions/checkout@v5`, `actions/setup-node@v6` і `actions/upload-artifact@v6`; кожен задає `runs.using: node24`.

## Інциденти запуску Windows CI у сесіях 6 і 7

- **Помилки:** `cmd /c ci.cmd` не знайшов скрипт через відсутність явного шляху до поточного каталогу. Запуск через PowerShell оператор `& .\ci.cmd` було відхилено, як і спробу використати `Start-Process`.
- **Виправлення:** задокументовано єдиний перевірений спосіб запуску Windows CI-скрипту: окрема команда `cmd.exe /d /c '.\ci.cmd'`. Цей виклик явно вказує шлях від поточного каталогу та успішно виконав `npm ci`, Jest із 100% покриттям, build і порівняння виводу артефакту.
