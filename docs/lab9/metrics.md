# Метрики ЛР9

## Автотесты

| Уровень | Набор | Количество |
|---|---|---|
| Unit web | `npm test` | 63 |
| E2E web | Playwright Chromium | 58 passed, 2 skipped |
| E2E mobile viewport | Playwright `mobile-chromium` | 4 passed, 1 skipped |
| API pytest | `tests/` | 122 |
| MCP unittest | `mcp-server/tests` | 25 |
| Mobile widget | `flutter test` | 49 |
| **Итого** | | **321** |

## Покрытие

| Компонент | Покрытие | Порог |
|---|---|---|
| Backend | 89,3% | 60% |
| Frontend | 94,9% строк | 60% |
| Mobile | 70,9% строк | 60% |

## Прогон

- Playwright Chromium: 55 passed, 2 skipped, 48,8 с без visual.
- Playwright visual: 3 passed, 4,1 с.
- Playwright mobile viewport: 4 passed, 1 skipped, 4,3 с.
- Flutter: 49 passed, около 5 с.
- Pytest lab9: 14 passed, 9,5 с.
- Backend полный набор: 122 теста, CI.

## Нестабильные тесты

В первом прогоне падали тесты карточки задачи и прав доступа. Причины:

1. `TaskDetail.expectOpen` проверял только видимость модального окна, а не завершение загрузки. Исправлено ожиданием `#detail-loading` и заголовка.
2. `BoardPage.selectProject` использовал скрытый select на desktop. Исправлено выбором проекта в боковой панели.
3. Тест прав создавал задачу с одинаковым названием. Исправлено уникальным суффиксом.

После исправлений полный прогон проходит без retry. В CI включены 2 retry только для сетевых сбоев.

## Вывод

Автотесты покрывают критические сценарии, API-контракты, права, адаптивность и доступность. Продукт готов к демонстрации, известные ограничения: visual baseline только Chromium, реальные email и push не отправляются.
