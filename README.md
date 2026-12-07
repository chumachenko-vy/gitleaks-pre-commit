# gitleaks pre-commit hook

Git pre-commit hook, що перевіряє staged-зміни на наявність секретів за допомогою [gitleaks](https://github.com/gitleaks/gitleaks). Якщо знайдено секрет, коміт відхиляється.

## Можливості

- перевірка лише того, що йде в коміт (`gitleaks git --pre-commit --staged`);
- автоматичне встановлення gitleaks останньої версії залежно від ОС та архітектури (Linux, macOS, Windows/Git Bash; x64, arm64) у `~/.local/bin`;
- увімкнення/вимкнення через `git config`;
- встановлення однією командою за методом `curl | sh`.

## Встановлення

У корені свого git-репозиторію:

```bash
curl -fsSL https://raw.githubusercontent.com/chumachenko-vy/gitleaks-pre-commit/main/install.sh | sh
```

Інсталятор:
1. завантажує `pre-commit` у `.git/hooks/` (наявний сторонній hook зберігається як `pre-commit.bak`);
2. вмикає перевірку: `git config gitleaks.enable true`.

gitleaks встановлюється автоматично під час першого коміту, якщо його немає в системі.

### Ручне встановлення

```bash
curl -fsSL https://raw.githubusercontent.com/chumachenko-vy/gitleaks-pre-commit/main/pre-commit -o .git/hooks/pre-commit
chmod +x .git/hooks/pre-commit
git config gitleaks.enable true
```

## Увімкнення / вимкнення

```bash
git config gitleaks.enable true
git config gitleaks.enable false
git config --global gitleaks.enable true
```

Якщо параметр не встановлено або він не `true`, hook пропускає перевірку.

## Перевірка на прикладі Telegram bot token

```bash
echo 'TELEGRAM_BOT_TOKEN = "5123456789:AAHdqTcvCH1vGWJxfSeofSAs0K5PALDsawq"' > bot.py
git add bot.py
git commit -m "test"
```

Результат:

```
Finding:     TELEGRAM_BOT_TOKEN = "REDACTED"
Secret:      REDACTED
RuleID:      telegram-bot-api-token
File:        bot.py
Line:        1

[pre-commit] ❌ Знайдено секрети. Коміт відхилено.
```

Токен у прикладі вигаданий.

## Хибні спрацювання

Додайте `Fingerprint` зі звіту gitleaks у файл `.gitleaksignore` у корені репозиторію, наприклад:

```
bot.py:telegram-bot-api-token:1
```

## Вимоги

- `git`, `curl`, `tar` (на Windows також `unzip`, наявний у Git Bash);
- bash для hook, POSIX sh для інсталятора.
