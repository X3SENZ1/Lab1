# Лабораторная работа 1. Создание таблиц

Вариант 23. Почтовые отделения и приём корреспонденции. Схема рассчитана на PostgreSQL.

## Запуск

1. Создайте пустую базу, например `lab23`, в pgAdmin.
2. Откройте Query Tool для этой базы. По очереди выполните [table.sql](table.sql) и [Insert.sql](Insert.sql). Получатся 12 отделений и 20 отправлений.
3. Выполните [verify_cascade.sql](verify_cascade.sql). Он проверяет минимальное число записей, каскадное обновление и каскадное удаление. Тестовые изменения откатываются.

Для запуска из терминала подставьте имя своего пользователя PostgreSQL.

```sh
createdb -U postgres lab23
psql -U postgres -d lab23 -v ON_ERROR_STOP=1 -f table.sql -f Insert.sql -f verify_cascade.sql
```

## Заполнение и схема

- Для ручного ввода в pgAdmin откройте `post_offices → View/Edit Data → All Rows`. Добавьте отделение с адресом, городом, индексом и телефоном. Оставьте код пустым, чтобы PostgreSQL присвоил его автоматически. Затем аналогично внесите отправление с этим кодом в `mail_acceptance`.
- Для импорта [CSV](post_offices_extended%20%281%29.csv) из папки репозитория выполните `psql -U postgres -d lab23 -f import_csv.psql`. Данные сначала загружаются во временную таблицу. При переносе 21 строки PostgreSQL выдаёт новые коды, поэтому коды из CSV не конфликтуют с отделениями из `Insert.sql`.
- В мастере pgAdmin для того же импорта загрузите CSV с заголовком в отдельную таблицу `csv_post_offices` со столбцами из `post_offices`. Перенесите в целевую таблицу `address, city, district, postal_code, phone` через `INSERT … SELECT` из [import_csv.psql](import_csv.psql).
- [Конструктор отделений](post_offices_constructor.png), [конструктор приёма корреспонденции](mail_acceptance_constructor.png) и [ERD](erd_diagram.png) показывают исходные таблицы и связь по `office_id`. Актуальные ограничения приведены в [table.sql](table.sql).
- [Проверка таблиц и внешнего ключа](pgadmin-verification.png) и [результат импорта 21 строки CSV](pgadmin-csv-import.png) сняты в настольном pgAdmin 4 на PostgreSQL 15.
