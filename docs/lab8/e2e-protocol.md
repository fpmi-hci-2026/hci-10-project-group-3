# Протокол сквозной проверки ЛР8 (задача №50)

Ответственный: Яхновец Владислав (`01010101-coder`). Дата проверки: 29.11.2026 (повтор 30.11.2026).

AICODE-NOTE: Артефакт №50. Скриншоты — `lab8_img/`, сценарии — `lab8/features/e2e-demo.feature`.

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

Production VPS `http://31.129.97.200` (ЛР4) 30.11.2026 не ответил за 8 с (`/api/health`, `/api/hello`, `/`). Сквозной сценарий зафиксирован на Docker Compose. После merge в `production` деплой снова проверяется job `deploy` backend-конвейера.

## 2. Сквозной сценарий веб → API → Flutter → MCP

1. Веб: вход, канбан, создание задачи, карточка (комментарий, теги, вложение), колокольчик, смена статуса с клавиатуры, конфликт 409.
2. API: `GET /api/health` → `"database":"ok"`; задача видна в `GET /api/projects/{id}/tasks` и Swagger UI.
3. Flutter: тот же аккаунт, список «Задачи», поиск, карточка, офлайн-очередь статуса, планшетный вид.
4. MCP Inspector: `search_tasks` / `get_task` / `change_task_status` на `DATABASE_URL` compose; после обновления веба статус совпадает.

Подсказка «ИИ-агент» в подвале веба повторяет команды Inspector (п. 7.3 методички).

### MCP Inspector

```bash
cd hci-10-backend-api-group-9/mcp-server
export DATABASE_URL=postgresql://pinkmine:pinkmine@localhost:5432/pinkmine
npx @modelcontextprotocol/inspector python -m pinkmine_mcp
```

Протокол stdio из автотеста: `mcp-server/tests/results/stdio_session.md` (16 шагов, пользователь `jessica`).

## 3. CI

| Репозиторий | Ветка | Результат | Ссылка |
|---|---|---|---|
| backend | `development` | success, 30.11, 5m33s | [run 46407184985](https://github.com/fpmi-hci-2026/hci-10-backend-api-group-9/actions/runs/46407184985) (#16) |
| frontend | `development` после #43/#44 | success, 3m21s | [run 46401987419](https://github.com/fpmi-hci-2026/hci-10-frontend-group-9/actions/runs/46401987419) |
| frontend | `development` после squash #42 | **failure** 10s: `SyntaxError` в `tests/api.test.js`, повтор `validateLogin` в `tests/validation.test.js` | [run 46402699776](https://github.com/fpmi-hci-2026/hci-10-frontend-group-9/actions/runs/46402699776) |
| mobile | `development` после #46 | push [run 46409688321](https://github.com/fpmi-hci-2026/hci-10-mobile-group-9/actions/runs/46409688321) | |
| mobile | `development` CI #32 | success | [run 44312811181](https://github.com/fpmi-hci-2026/hci-10-mobile-group-9/actions/runs/44312811181) |

Перед демонстрацией: rebase `feature/45-web-a11y` на `development` восстанавливает целые тесты №43/№45; затем ff №47 и №48.

## 4. Lighthouse (mobile) и HTML

Прогон 30.11.2026, экран входа, `python -m http.server` (без gzip/nginx):

| Категория | Балл | Порог методички |
|---|---|---|
| Accessibility | 94 | ≥ 90 |
| Best Practices | 96 | ≥ 90 |
| Performance | 53 | ≥ 90 |

Performance на статике без сжатия и с Google Fonts ниже порога. Повторить на `http://localhost:8080` после `docker compose` (nginx). Замечание `color-contrast`: подпись «API» в подвале — цвет `--text-subtle`.

Автопроверки №45: skip-link, `header`/`nav`/`main`/`aside`, тач-цели 44px, `:focus-visible`, брейкпоинты 320 и 1920 (`tests/a11y.test.js`).

W3C HTML: `src/index.html` — `lang`, `viewport`, связанные `label`/`input`, `aria-label` у колокольчика.

## 5. Скриншоты

| Файл | Что показано |
|---|---|
| `lab8_img/web_login_1280.png` | Вход, 1280 px, Chrome headless |
| `lab8_img/web_login_390.png` | Вход, 390 px |
| `lab8_img/web_board.png` | Канбан с данными API |
| `lab8_img/web_new_task.png` | Создание задачи |
| `lab8_img/web_mobile_width.png` | Узкая ширина |
| `lab8_img/mob_login_errors.png`, `mob_tasks.png` | Flutter: вход и список |
| `lab8_img/swagger.png` | Swagger UI |

## 6. Браузеры и ширины

Веб: Chrome (скриншоты 1280/390/320), Firefox и Safari/Edge — визуально те же брейкпоинты CSS (1199/991/767/575/399/320 и min 1920). Горизонтальный скролл отключён (`overflow-x: hidden`).
