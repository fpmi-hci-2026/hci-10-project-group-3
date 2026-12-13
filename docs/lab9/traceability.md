# Матрица трассируемости ЛР9

| Требование / user story | Тест-кейсы | Автотесты |
|---|---|---|
| US-1 Регистрация и вход | TC-01, TC-02, TC-03, TC-04 | `auth.spec.js`, `api.spec.js` |
| US-2 Восстановление доступа | TC-04 | `auth.spec.js`, `pwa.spec.js` |
| US-3 Проекты и команда | TC-25, TC-26 | `permissions.spec.js` |
| US-4 Создание задачи | TC-08, TC-09, TC-10, TC-11 | `tasks.spec.js`, `validation.spec.js` |
| US-5 Список и фильтры | TC-20, TC-21, TC-22, TC-24 | `search.spec.js` |
| US-6 Статусы и сроки | TC-13, TC-14, TC-19 | `tasks.spec.js` |
| US-7 Комментарии | TC-15 | `tasks.spec.js` |
| US-8 Вложения | TC-15 | widget-тесты mobile, API-тесты backend |
| US-9 Уведомления | TC-33 | `states.spec.js` |
| US-10 Роли и права | TC-26, TC-27, TC-28 | `permissions.spec.js`, `api.spec.js` |
| US-11 Избранное | TC-18 | `tasks.spec.js`, `search.spec.js` |
| US-12 Поиск по всем проектам | TC-23 | `search.spec.js` |
| US-13 Удаление задачи | TC-16, TC-17 | `tasks.spec.js`, `api.spec.js` |
| US-14 Пагинация | TC-41, TC-50 | `pagination.spec.js`, `api.spec.js` |
| FR-1 Коды ошибок API | TC-42–TC-51 | `api.spec.js`, `test_lab9_api.py` |
| FR-2 Оптимистическая блокировка | TC-49 | `api.spec.js`, `test_tasks.py` |
| NFR-1 Адаптивность | TC-34, TC-35 | `responsive.spec.js` |
| NFR-2 Доступность | TC-36, TC-37, TC-38 | `a11y.spec.js`, `responsive.spec.js` |
| NFR-3 PWA | TC-39 | `pwa.spec.js` |
| NFR-4 Тёмная тема | TC-40 | `pwa.spec.js` |
| NFR-5 Производительность | smoke k6 | `e2e/load/smoke.js` |
| NFR-6 Офлайн-очередь mobile | TC-30 | `status_queue_test.dart` |

Полные тест-кейсы: [test-cases.md](test-cases.md).
