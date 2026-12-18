# Агент Node.js Release Engineer

**Студент:** Циндра Юліан Юрійович  
**Група:** КІ-401  
**№ у списку:** 21  
**Варіант:** 3 (21 за модулем 6)

## Проєкт

Репозиторій містить manifest агента GitHub Copilot для підготовки навчального Node.js-проєкту `hello`. Агент описує CommonJS на Node.js 22 LTS або новішому, npm scripts, Jest, 100% рядкове покриття, складання самодостатнього `dist/hello.cjs` і CI на Ubuntu, Windows та macOS.

Команда `init` готує робочий проєкт `hello` разом із конфігурацією агента, skills, командами й документацією. Проєкт використовує CommonJS, Node.js 22 або новіший, npm та Jest.

## Запуск `hello`

```powershell
node src/cli.js
```

Очікуваний вивід:

```text
Hello World
```

Повний конвеєр перевірок описано в [docs/usage.md](docs/usage.md).

## Запуск агента

У Windows PowerShell або Git Bash із кореня репозиторію:

```text
copilot --agent node-release
```

У сесії Copilot виконайте:

```text
/init
```

Докладні інструкції та локальні команди наведено в [docs/usage.md](docs/usage.md); архітектура — у [docs/architecture.md](docs/architecture.md).
