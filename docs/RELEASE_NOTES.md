# Время 2.10.0

18 декабря 2026 года. Сборка 52.

- В коллекцию POLJOT вошли три варианта модели 96 с датой и модель 29 со счётчиком десятых долей секунды. Всего доступно 45 тем.
- Хронографом можно управлять кнопками корпуса и через меню Interaction. Состояние общего измерения сохраняется после перезапуска.
- Добавлена установка из Терминала с проверкой контрольной суммы и подписи.

[6S21.961224](https://poljot.pro/catalog/poljot/model%2096/naruchnye_chasy_poljot_model%2096_6s21_961224.html) · [6S21.961227](https://poljot.pro/catalog/poljot/model%2096/naruchnye_chasy_poljot_model%2096_6s21_961227.html) · [6S21.961226](https://poljot.pro/catalog/poljot/model%2096/naruchnye_chasy_poljot_model%2096_6s21_961226.html) · [VD55.291234](https://poljot.pro/catalog/poljot/elbrus/naruchnye_chasy_poljot_model%2029_vd55_291234.html)

## Установка

Завершите «Время» и выполните в Терминале

```sh
curl -fsSL https://raw.githubusercontent.com/lesa80/time/v2.10.0/install.sh -o install-vremya.sh && bash install-vremya.sh
```

Или распакуйте `Vremya-2.10.0-macOS-universal.zip` и перенесите приложение в «Программы». Для проверки архива скачайте рядом `SHA256SUMS` и выполните `shasum -a 256 -c SHA256SUMS`.

Универсальная тестовая сборка для macOS 13 и новее, Intel и Apple Silicon. Подпись ad-hoc, без нотариализации Apple.

Графика циферблатов адаптирована по фотографиям POLJOT. Часть шкал и стрелки реконструированы. [Источники и права](https://github.com/lesa80/time/blob/v2.10.0/THIRD_PARTY_NOTICES.md)
