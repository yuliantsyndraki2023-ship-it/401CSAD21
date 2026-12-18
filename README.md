# Агент Node.js Release Engineer

**Студент:** Циндра Юліан Юрійович  
**Група:** КІ-401  
**№ у списку:** 21  
**Варіант:** 3 (21 за модулем 6)

## Проєкт

Репозиторій містить manifest агента GitHub Copilot для підготовки навчального Node.js-проєкту `hello`. Агент описує CommonJS на Node.js 22 LTS або новішому, npm scripts, Jest, 100% рядкове покриття, складання самодостатнього `dist/hello.cjs` і CI на Ubuntu, Windows та macOS.

На цьому етапі додано лише конфігурацію агента, skills, команди й документацію. Код проєкту, `package.json`, тести та workflow цільового `hello` буде створено командою `init`.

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
