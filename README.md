# Pinkmine

[![CI backend](https://github.com/fpmi-hci-2026/hci-10-backend-api-group-9/actions/workflows/ci.yml/badge.svg)](https://github.com/fpmi-hci-2026/hci-10-backend-api-group-9/actions/workflows/ci.yml)
[![CI web](https://github.com/fpmi-hci-2026/hci-10-frontend-group-9/actions/workflows/ci.yml/badge.svg)](https://github.com/fpmi-hci-2026/hci-10-frontend-group-9/actions/workflows/ci.yml)
[![CI mobile](https://github.com/fpmi-hci-2026/hci-10-mobile-group-9/actions/workflows/ci.yml/badge.svg)](https://github.com/fpmi-hci-2026/hci-10-mobile-group-9/actions/workflows/ci.yml)

## Description:

Pinkmine — кроссплатформенная система управления проектами для небольших команд. В ней создаются проекты, формируется команда с ролями (администратор системы, менеджер проекта, участник команды), а задачи ведутся списком и на Канбан-доске с фильтрацией по статусу, типу, сроку, исполнителю и тегу. Задача проходит статусы «Новая», «В работе», «На проверке», «Отложена», «Готова», «Закрыта», а исполнитель получает уведомления о назначении, комментариях и просрочке. Система состоит из веб-клиента, мобильного приложения для Android на Flutter и сервера с REST API на Python и Flask. Для работы с задачами через AI-ассистента реализован MCP-сервер.

## Installation:

1. Клонировать репозитории проекта в одну папку:

```bash
git clone https://github.com/fpmi-hci-2026/hci-10-project-group-3.git
git clone https://github.com/fpmi-hci-2026/hci-10-backend-api-group-9.git
git clone https://github.com/fpmi-hci-2026/hci-10-frontend-group-9.git
git clone https://github.com/fpmi-hci-2026/hci-10-mobile-group-9.git
```

2. Запустить сервер, веб-клиент и PostgreSQL в Docker (нужен Docker с Compose v2):

```bash
cd hci-10-project-group-3
cp .env.example .env
docker compose up --build
```

Схема БД `docs/pinkmine_schema.sql` применяется при первом запуске контейнера PostgreSQL.

3. Mock-сервер API по спецификации OpenAPI:

```bash
cd hci-10-backend-api-group-9/api
pip install flask pyyaml jsonschema
python mock/mock_server.py --port 4010
```

4. MCP-сервер:

```bash
cd hci-10-backend-api-group-9/mcp-server
pip install -r requirements.txt
export DATABASE_URL=postgresql://pinkmine:pinkmine@localhost:5432/pinkmine   # общая база из docker compose
python -m pinkmine_mcp --reset
```

5. Мобильное приложение: `flutter run` в папке `hci-10-mobile-group-9`.

## Sub modules:

| Репозиторий | Описание |
|---|---|
| [hci-10-backend-api-group-9](https://github.com/fpmi-hci-2026/hci-10-backend-api-group-9) | Сервер на Python и Flask: REST API (спецификация OpenAPI, mock-сервер, тесты, коллекция Bruno), MCP-сервер, Dockerfile, CI/CD с деплоем на сервер |
| [hci-10-frontend-group-9](https://github.com/fpmi-hci-2026/hci-10-frontend-group-9) | Веб-клиент (PWA, mobile-first): Канбан-доска, проекты, команда и приглашения, карточка задачи, уведомления, избранное и поиск, тёмная тема. Раздаётся nginx в Docker |
| [hci-10-mobile-group-9](https://github.com/fpmi-hci-2026/hci-10-mobile-group-9) | Мобильное приложение для Android на Flutter: задачи с фильтрами и поиском, карточка и создание задачи, проекты, календарь, профиль, уведомления, офлайн-очередь смены статуса |

## Usage:

После `docker compose up`:

| Сервис | Адрес |
|---|---|
| Веб-клиент | http://localhost:8080 |
| REST API (состояние) | http://localhost:8000/api/health |
| REST API (Hello World) | http://localhost:8000/api/hello |
| Swagger UI реализованных маршрутов | http://localhost:8000/api/docs |
| PostgreSQL | localhost:5432, БД `pinkmine` |

Демо-данные и миграции после первого запуска:

```bash
docker compose exec backend python -m flask --app wsgi seed
docker compose exec -T db psql -U pinkmine -d pinkmine < ../hci-10-backend-api-group-9/deploy/migrations/001_task_favorites_delete.sql
```

- Развёрнутое приложение (ветка production): веб-клиент http://62.113.106.49/, API http://62.113.106.49/api/health, Swagger UI http://62.113.106.49/api/docs. Демо-вход: `anna@pinkmine.by` / `pinkmine`.
- Документация проекта: [вики](https://github.com/fpmi-hci-2026/hci-10-project-group-3/wiki), в том числе [проектирование промптов](https://github.com/fpmi-hci-2026/hci-10-project-group-3/wiki/AI-Prompts).
- Презентация проекта: [Google Slides](https://docs.google.com/presentation/d/1bmTvbS5pMDPZZjjrscARLKjCcr3VsGyd/edit).
- Лабораторная работа 9: [тест-план](docs/lab9/test-plan.md), [тест-кейсы](docs/lab9/test-cases.md), [дефекты](docs/lab9/defects.md), [метрики](docs/lab9/metrics.md).
- Отчёты по лабораторным работам:
  - [Лабораторная работа 1](docs/reports/lab1.pdf)
  - [Лабораторная работа 2](docs/reports/lab2.pdf)
  - [Лабораторная работа 3](docs/reports/lab3.pdf)
  - [Лабораторная работа 4](docs/reports/lab4.pdf)
  - [Лабораторная работа 5](docs/reports/lab5.pdf)
  - [Лабораторная работа 6](docs/reports/lab6.pdf)
  - [Лабораторная работа 7](docs/reports/lab7.pdf)
  - [Лабораторная работа 8](docs/reports/lab8.pdf)
  - [Лабораторная работа 9](docs/reports/lab9.pdf)
- Сквозная проверка ЛР8: [docs/lab8/e2e-protocol.md](docs/lab8/e2e-protocol.md).
- Схема базы данных: [docs/pinkmine_schema.sql](docs/pinkmine_schema.sql), описание на странице [Схема базы данных](https://github.com/fpmi-hci-2026/hci-10-project-group-3/wiki/Database-Schema).
- Спецификация API: [docs/api/openapi.yaml](docs/api/openapi.yaml), описание и примеры запросов на странице [API-проекта](https://github.com/fpmi-hci-2026/hci-10-project-group-3/wiki/Project-API).
- Документация API в Swagger UI: в папке `docs` выполнить `python -m http.server 8000` и открыть http://localhost:8000/api/.
- MCP-сервер для Claude Desktop, Cursor и MCP Inspector: страница [MCP-сервер](https://github.com/fpmi-hci-2026/hci-10-project-group-3/wiki/MCP-Server).
- Локальная проверка качества кода: `docker compose -f infra/sonarqube/docker-compose.yml up -d`, затем `infra/sonarqube/scan.sh <путь к репозиторию>`.

## Contributing:

Правила работы с ветками и задачами описаны в [CONTRIBUTING.md](CONTRIBUTING.md). Задачи ведутся в GitHub Projects.

Команда группы 10, ФПМИ БГУ:

- Беглецов Герман
- Сидорская Дарья
- Яхновец Владислав
