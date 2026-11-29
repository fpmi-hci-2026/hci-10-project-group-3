# language: ru
# AICODE-NOTE: Протокол №50 в формате Gherkin. Шаги — сценарий демонстрации, не автотесты.
Функция: Сквозная проверка Pinkmine после ЛР8

  Контекст:
    Дано репозитории backend, frontend и project лежат рядом
    И файл .env скопирован из .env.example основного репозитория

  Сценарий: Docker Compose поднимает веб и API
    Когда команда "docker compose up --build" выполнена в hci-10-project-group-3
    Тогда http://localhost:8000/api/health отвечает с "database": "ok"
    И http://localhost:8080 открывает экран входа Pinkmine
    И http://localhost:8000/api/docs открывает Swagger UI

  Сценарий: Веб создаёт задачу через REST API
    Дано вход anna@pinkmine.by / pinkmine
    Когда пользователь создаёт задачу на канбан-доске
    Тогда задача появляется в колонке «Новая»
    И GET /api/projects/{id}/tasks возвращает эту задачу

  Сценарий: Flutter показывает ту же задачу
    Дано приложение запущено с --dart-define=API_URL=http://10.0.2.2:8000
    Когда пользователь входит тем же аккаунтом
    Тогда задача видна в списке «Задачи»
    И открытие карточки показывает название, статус и комментарии

  Сценарий: MCP Inspector читает и меняет задачу в той же БД
    Дано MCP-сервер запущен с DATABASE_URL на PostgreSQL compose
    Когда в Inspector вызван search_tasks и get_task
    Тогда карточка совпадает с данными веба
    И change_task_status с expected_version обновляет доску после обновления страницы

  Сценарий: CI зелёный на development после вливания клиентских веток
    Тогда конвейер backend на development успешен
    И конвейер frontend на development успешен
    И конвейер mobile на development успешен

  Сценарий: Lighthouse mobile на экране входа
    Тогда Accessibility не ниже 90
    И Best Practices не ниже 90
    И Performance фиксируется протоколом (на python-http без gzip ниже порога 90)
