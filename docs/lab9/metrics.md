# Метрики ЛР9

## Автотесты

| Уровень | Набор | Количество |
|---|---|---|
| Unit web | `npm test` | 64 |
| E2E web | Playwright Chromium | 61 passed, 2 skipped |
| E2E mobile viewport | Playwright `mobile-chromium` | 4 passed, 1 skipped |
| E2E CI production | Playwright Chromium + Firefox | 79 passed, 52 skipped |
| API Playwright | `e2e/tests/api.spec.js` | 14 |
| API pytest | `tests/` | 129 |
| MCP unittest | `mcp-server/tests` | 25 |
| Mobile widget | `flutter test` | 49 |
| **Итого** | | **346** |

## Покрытие

| Компонент | Покрытие | Порог |
|---|---|---|
| Backend | 89,7% | 60% |
| Frontend | 89,1% строк | 60% |
| Mobile | 70,4% строк | 60% |

## Прогон

- Playwright локально: 65 passed, 3 skipped, 59,3 с.
- Playwright CI production: 79 passed, 52 skipped, 4 м 59 с.
- Flutter: 49 passed, покрытие 70,4%.
- Pytest lab9: 21 passed (`tests/test_lab9_*.py`), 9,5 с.
- Playwright API (`e2e/tests/api.spec.js`): 14 passed.
- Backend полный набор: 129 тестов `pytest`, покрытие 89,7%, CI.

## Нестабильные тесты

В первом прогоне падали тесты карточки задачи и прав доступа. Причины:

1. `TaskDetail.expectOpen` проверял только видимость модального окна, а не завершение загрузки. Исправлено ожиданием `#detail-loading` и заголовка.
2. `BoardPage.selectProject` использовал скрытый select на desktop. Исправлено выбором проекта в боковой панели.
3. Тест прав создавал задачу с одинаковым названием. Исправлено уникальным суффиксом.

После исправлений полный прогон проходит без retry. В CI включены 2 retry только для сетевых сбоев.

## Вывод

Автотесты покрывают критические сценарии, API-контракты, права, адаптивность и доступность. Продукт готов к демонстрации, известные ограничения: visual baseline только Chromium, реальные email и push не отправляются.



