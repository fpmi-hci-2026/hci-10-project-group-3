# Протокол сквозной проверки ЛР8 (задача №50)

Ответственный: Яхновец Владислав (`01010101-coder`). Итоговая проверка после релиза: 01.12.2026.

Скриншоты — `img/`, сценарии — `features/e2e-demo.feature`.

## 1. Окружение

Репозитории в одной папке:

```bash
git clone https://github.com/fpmi-hci-2026/hci-10-project-group-3.git
git clone https://github.com/fpmi-hci-2026/hci-10-backend-api-group-9.git
git clone https://github.com/fpmi-hci-2026/hci-10-frontend-group-9.git
git clone https://github.com/fpmi-hci-2026/hci-10-mobile-group-9.git
cd hci-10-project-group-3
cp .env.example .env
docker compose up --build
```

| Сервис | Адрес |
|---|---|
| Веб-клиент | http://localhost:8080 |
| REST API | http://localhost:8000/api/health |
| Swagger UI | http://localhost:8000/api/docs |
| PostgreSQL | localhost:5432, БД `pinkmine` |

Демо-вход: `anna@pinkmine.by` / `pinkmine`.

Production-сервер развёрнут на `http://62.113.106.49/`:
- веб-клиент: `http://62.113.106.49/` (HTTP 200);
- состояние API: `http://62.113.106.49/api/health` → `{"database":"ok","environment":"production","status":"ok"}`;
- документация API: `http://62.113.106.49/api/docs` (53 операции спецификации OpenAPI + служебные `/api/health`, `/api/hello`).

## 2. Сквозной сценарий веб → API → Flutter → MCP

1. Веб: вход, канбан, создание задачи, карточка (комментарий, теги, вложение, избранное, удаление с подтверждением), поиск по всем проектам, колокольчик уведомлений, смена статуса с клавиатуры, конфликт `409`.
2. API: `GET /api/health` → `"database":"ok"`; задача видна в `GET /api/projects/{id}/tasks`, `GET /api/tasks?q=` и Swagger UI.
3. Flutter: тот же аккаунт, список «Задачи», фильтры и избранное, поиск по всем проектам, карточка, профиль с настройками и справкой, офлайн-очередь статуса, планшетный вид.
4. MCP Inspector: `list_projects`, `search_tasks`, `get_task`, `change_task_status` на общей `DATABASE_URL` из Docker Compose; данные, созданные в веб-клиенте, сразу видны в MCP.

Подсказка «ИИ-агент» в подвале веба повторяет команды Inspector (п. 7.3 методички).

### MCP Inspector

```bash
cd hci-10-backend-api-group-9/mcp-server
export DATABASE_URL=postgresql://pinkmine:pinkmine@localhost:5432/pinkmine
npx @modelcontextprotocol/inspector python -m pinkmine_mcp
```

Протокол stdio из автотеста: `mcp-server/tests/results/stdio_session.md` (16 шагов, пользователь `jessica`).

## 3. CI/CD (итоговые запуски релиза ЛР8)

| Репозиторий | Ветка | Этапы и результат |
|---|---|---|
| backend | `development` → `production` (PR #70, #71) | success: `ruff`, `pytest` (108), контракт mock (97/97) и live (16), MCP (25), SonarQube (89,3 %, gate OK), Docker + deploy на `62.113.106.49` (run №57) |
| frontend | `development` → `production` (PR #9, #10) | success: `npm test` (63 теста, покрытие логики 89 %), SonarQube, nginx Docker + deploy на `62.113.106.49` (run №27) |
| mobile | `development` → `production` (PR #5, #6) | success: `dart format`, `flutter analyze` (0 замечаний), `flutter test` (48 тестов, покрытие 70,9 %), сборка APK (run №21) |

## 4. Lighthouse (mobile) и W3C HTML

Итоговые замеры на сборке nginx после перехода на системный стек шрифтов, включения gzip и кэширования:

| Категория | Локально (Docker) | Сервер `62.113.106.49` | Порог методички |
|---|---|---|---|
| Performance | 100 | 93 | ≥ 90 |
| Accessibility | 100 | 100 | ≥ 90 |
| Best Practices | 100 | 79 (HTTP без TLS) | ≥ 90 |
| SEO | 100 | 100 | — |

На сервере снижение Best Practices обусловлено только отсутствием HTTPS/TLS (аудиты `is-on-https` и `redirects-http`).

Автопроверки (`tests/a11y.test.js`): синтаксис всех ES-модулей (`node --check`), ориентиры, skip-link, связанные `label`/`input`, `alt`, `aria`-атрибуты, тач-цели ≥ 44 px, `:focus-visible`, mobile-first без `max-width`, `clamp()`, `safe-area-inset`, тёмная тема и PWA.

W3C Validator (`validator.w3.org/nu` по URL `http://62.113.106.49/`): 0 ошибок.

## 5. Скриншоты

| Файл | Что показано |
|---|---|
| `img/web_login_1280.png` | Вход, 1280 px |
| `img/web_login_390.png` | Вход, 390 px |
| `img/web_board.png` | Канбан с данными API |
| `img/web_new_task.png` | Создание задачи |
| `img/web_mobile_width.png` | Узкая ширина |
| `img/mob_login_errors.png`, `mob_tasks.png` | Flutter: вход и список |
| `img/swagger.png` | Swagger UI |

Полный набор скриншотов всех экранов, тем, браузеров и разрешений приведён в [итоговом отчёте ЛР8](../reports/lab8.pdf).

## 6. Браузеры и ширины

Отображение подтверждено в Google Chrome, Mozilla Firefox и Microsoft Edge на ширинах 320, 375, 768, 1024, 1440 и 1920 px (mobile-first брейкпоинты `min-width`: 480 / 768 / 992 / 1200 / 1680 px). Горизонтальный скролл отсутствует.
