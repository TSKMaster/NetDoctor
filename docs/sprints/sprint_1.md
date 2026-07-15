# Sprint 1: Baseline Collection Foundation

## Goal

Подготовить первый рабочий вертикальный срез NetDoctor: импорт скриптов на MikroTik, настройка объекта, сканирование дефолтного диапазона `172.22.1.1` - `172.22.14.254` и экспорт baseline-файлов JSON/TXT для сохранения на ноутбуке.

## Steps

1. Уточнить технические ограничения RouterOS scripting для MVP.
   - Проверить синтаксис создания файлов, массивов/строк, вызова `/tool ip-scan`, чтения ARP и получения RouterOS metadata.
   - Зафиксировать минимальный поддерживаемый RouterOS v7 сценарий в `docs/technical/`.

2. Создать базовую структуру репозитория.
   - Добавить `scripts/install.rsc`.
   - Добавить `scripts/config.rsc`.
   - Добавить `scripts/modules/`.
   - Добавить placeholder-файлы для `baseline.rsc`, `devices.rsc`, `vendors.rsc`, `export.rsc`, `full-scan.rsc`.

3. Реализовать `netdoctor-config`.
   - Переменные: site name, diagnostic interface, temporary NetDoctor IP, scan timeout.
   - Дефолтный site name для MVP: `test-object`.
   - Дефолтный scan range: `172.22.1.1` - `172.22.14.254`.
   - Представить диапазон как список подсетей `172.22.1.0/24` - `172.22.14.0/24`, чтобы RouterOS мог сканировать их последовательно.

4. Реализовать установщик `install.rsc`.
   - Создать или обновить system scripts NetDoctor.
   - Установщик должен быть повторно запускаемым без ручной очистки старых скриптов.
   - После установки в log вывести краткую инструкцию: отредактировать config и запустить `netdoctor-create-baseline`.

5. Реализовать модуль discovery.
   - Последовательно сканировать все подсети из config.
   - Собирать IP, MAC, hostname при наличии и source обнаружения.
   - Не останавливать весь запуск при ошибке или timeout одной подсети.

6. Реализовать offline vendor recognition.
   - Добавить компактный OUI map для MikroTik, Hikvision, Dahua, TP-Link, Ubiquiti, Cisco, HP, Dell, Ruijie.
   - Для неизвестных MAC ставить `Unknown`.

7. Реализовать baseline builder.
   - Собрать metadata запуска: site name, timestamp, RouterOS version, router identity, diagnostic interface, scan ranges.
   - Сформировать devices list, vendor summary, unknown vendors и scan status.
   - Использовать MAC как основной идентификатор устройства.

8. Реализовать export.
   - Создать JSON baseline для будущего сравнения.
   - Создать TXT baseline для ручного просмотра.
   - Сохранять файлы в RouterOS Files с именами `baseline-<site>-<timestamp>.json` и `baseline-<site>-<timestamp>.txt`, например `baseline-test-object-YYYY-MM-DD-HHMM.json`.

9. Подготовить минимальную инструкцию для инженера.
   - Как импортировать `install.rsc`.
   - Какие поля поменять в config.
   - Как запустить `netdoctor-create-baseline`.
   - Как выгрузить JSON/TXT baseline на ноутбук.

10. Проверить Sprint 1 acceptance criteria.
    - Скрипты импортируются на RouterOS v7.
    - Запуск baseline проходит по диапазону `172.22.1.1` - `172.22.14.254`.
    - Создаются JSON и TXT файлы.
    - В TXT виден полный список найденных IP.
    - В JSON есть metadata, devices, vendors, unknown vendors и scan status.
    - Ошибка одной подсети не ломает экспорт результата.

## Out of Scope

- Baseline comparison.
- Change detection.
- DHCP diagnostics.
- IP conflict diagnostics.
- Interface diagnostics.
- Broadcast/ARP diagnostics.
- Web UI.
