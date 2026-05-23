# Teammates

Веб-приложение для поиска сокомандников для онлайн-игр.

- Регистрация / вход (Rails sessions + `has_secure_password`).
- Анкета пользователя: ник, возраст, страна, язык, стиль игры, голос, цвет, биография.
- Список любимых игр в анкете с ролью, рангом и часами в неделю.
- Лента игроков с фильтрами (игра, роль, ранг, язык, страна, возраст, голос, стиль).
- Алгоритм подбора по общим играм, рангам, языку, стране, стилю и возрасту.
- Лайки → автоматическое создание матча при взаимности → личный чат.

## Стек

- Ruby 4.0.1, Rails 8.1.3
- PostgreSQL 16
- Tailwind CSS 4
- Hotwire (Turbo, Stimulus), Importmap

---

## Запуск через Docker (рекомендуемый способ)

Этим способом можно запустить проект на любой машине, где есть Docker — без локальной установки Ruby, Rails и PostgreSQL.

### Что нужно установить

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (Windows / macOS) или Docker Engine + Docker Compose v2 (Linux)

### Запуск

```bash
git clone https://github.com/Sanokpenok2/WebProject.git teammates
cd teammates

# (необязательно) скопировать пример .env и поправить пароль/порт
cp .env.example .env

docker compose up --build
```

Первый запуск займёт несколько минут — Docker скачивает образы, ставит гемы и применяет миграции с сидами. После запуска откройте в браузере:

http://localhost:3000

### Тестовые аккаунты

Сидер автоматически создаёт 12 игр и 8 пользователей. Пароль у всех — `password123`.

| Email | Никнейм |
|-------|---------|
| `alice@example.com` | AliceTheBrave |
| `bob@example.com` | BobShooter |
| `carol@example.com` | CarolHealz |
| `dmitry@example.com` | Dmitry_Tank |
| `elena@example.com` | ElenaSniper |
| `felix@example.com` | FelixBuilder |
| `gleb@example.com` | GlebTactic |
| `irina@example.com` | IrinaMystic |

### Полезные команды Docker

```bash
docker compose up                  # запуск (после первой сборки)
docker compose up -d               # запуск в фоне
docker compose logs -f web         # смотреть логи приложения
docker compose stop                # остановить
docker compose down                # остановить и удалить контейнеры
docker compose down -v             # + удалить данные БД (полный сброс)

# Зайти в контейнер с приложением
docker compose exec web bash

# Выполнить произвольную rails-команду
docker compose exec web bin/rails console
docker compose exec web bin/rails db:migrate
docker compose exec web bin/rails db:seed
```

### Чтобы не пересоздавать БД при каждом запуске

В `.env` выставите `SEED_ON_BOOT=false` после первого запуска. Миграции при этом продолжат применяться автоматически.

---

## Локальный запуск (без Docker)

Требуется установленный Ruby 4.0.1, Rails 8.1.3 и PostgreSQL.

```bash
bundle install
# Укажите пароль вашего PostgreSQL
export DATABASE_PASSWORD=ваш_пароль    # Linux / macOS
# или
$env:DATABASE_PASSWORD = "ваш_пароль"  # PowerShell

bin/rails db:create db:migrate db:seed
bin/rails server
```

Откройте http://localhost:3000.

---

## Структура

```
app/
  controllers/   # sessions, users, profiles, feed, matches, chat_rooms, messages, games
  models/        # User, Profile, Game, GameProfile, Like, Match, ChatRoom, Message
  services/      # MatchingService — подбор кандидатов по похожести
  views/         # Tailwind-интерфейс (ERB)
  javascript/controllers/  # Stimulus
config/
  routes.rb
db/
  migrate/       # 8 миграций
  seeds.rb       # игры + тестовые пользователи
```
