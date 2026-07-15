# NetDoctor Work Plan

## Summary

NetDoctor MVP строится вокруг создания цифрового инвентаря объекта: MikroTik сканирует сеть, собирает список устройств и экспортирует baseline-файл, который инженер сохраняет на ноутбуке как постоянную базу объекта.

Первый этап проекта intentionally inventory-first: диагностика появляется позже, когда уже есть эталонная картина сети. Роутер используется как временный полевой appliance для сбора данных, а постоянные данные клиента хранятся на ноутбуке.

## Key Changes

- Создать структуру проекта:
  - `scripts/install.rsc`
  - `scripts/config.rsc`
  - `scripts/modules/baseline.rsc`
  - `scripts/modules/devices.rsc`
  - `scripts/modules/export.rsc`
  - `scripts/modules/vendors.rsc`
  - `scripts/modules/full-scan.rsc`
  - `docs/`
- `install.rsc` должен создавать или обновлять RouterOS system scripts:
  - `netdoctor-config`
  - `netdoctor-create-baseline`
  - `netdoctor-full-scan`
  - `netdoctor-devices`
  - `netdoctor-vendors`
  - `netdoctor-export`
- Основной MVP workflow:
  - инженер подключает MikroTik к изолированной сети объекта;
  - при необходимости меняет site name, диагностический интерфейс, временный IP NetDoctor и один или несколько scan ranges;
  - дефолтное имя объекта для MVP: `test-object`;
  - запускает `netdoctor-create-baseline`;
  - MikroTik собирает inventory и сохраняет выгружаемые файлы в RouterOS Files;
  - инженер выгружает baseline на ноутбук и хранит его в папке клиента.
- Диапазоны сканирования:
  - сканер должен поддерживать несколько подсетей за один запуск;
  - дефолтный диапазон для текущего объекта: `172.22.1.1` - `172.22.14.254`;
  - реализация может проходить этот диапазон как набор `/24` подсетей: `172.22.1.0/24` - `172.22.14.0/24`.
- MVP данные по устройству:
  - IP address;
  - MAC address;
  - Vendor по offline OUI map;
  - Hostname, если доступен;
  - Device Type, если можно определить без рискованных действий;
  - First Seen timestamp;
  - source обнаружения.
- Идентичность устройства:
  - MAC address считается основным идентификатором;
  - IP address считается вторичным атрибутом;
  - будущие сравнения должны опираться на приоритет: MAC, vendor, hostname, IP.
- Экспорт baseline:
  - основной формат MVP: JSON для машинной обработки и будущего сравнения;
  - дополнительный формат MVP: TXT для ручного просмотра;
  - файлы именуются по site name и timestamp, например `baseline-test-object-YYYY-MM-DD-HHMM.json` и `baseline-test-object-YYYY-MM-DD-HHMM.txt`.
- Customer profiles:
  - профиль объекта в MVP хранится на ноутбуке, не как постоянная база на MikroTik;
  - рекомендуемая структура на ноутбуке: `Objects/<SiteName>/Baseline`, `Objects/<SiteName>/Reports`, `Objects/<SiteName>/Annotations`, `Objects/<SiteName>/Metadata`.
- Device annotation:
  - в MVP подготовить формат для friendly names, но не требовать полноценного UI;
  - аннотации должны быть совместимы с будущими отчетами: MAC address -> friendly name/device type/comment.

## Deferred Features

- Phase 2:
  - baseline comparison;
  - change detection;
  - historical reports;
  - unknown device detection;
  - vendor statistics beyond basic inventory summary.
- Phase 3:
  - DHCP detection;
  - IP conflict detection;
  - interface diagnostics;
  - broadcast analysis;
  - ARP analysis;
  - network health score;
  - expert recommendations.

## Output Format

- JSON baseline должен содержать:
  - metadata: project version, site name, scan timestamp, RouterOS version, router identity, diagnostic interface, scan ranges;
  - devices: массив найденных устройств;
  - vendors: summary по производителям;
  - unknown vendors: список MAC/IP без распознанного OUI;
  - scan status: успешные диапазоны, диапазоны с timeout/error, общее количество найденных устройств.
- TXT baseline должен содержать:
  - человекочитаемый заголовок NetDoctor Baseline;
  - site name, дата и время, RouterOS version, diagnostic interface, scan ranges;
  - общее количество устройств;
  - таблицу устройств: IP, MAC, vendor, hostname, device type, first seen, source;
  - краткую статистику vendors;
  - список unknown vendors.

## Test Plan

- Проверить импорт `install.rsc` на RouterOS v7 без ручной правки system scripts после импорта.
- Проверить запуск `netdoctor-create-baseline` с дефолтным диапазоном `172.22.1.1` - `172.22.14.254`.
- Проверить поддержку нескольких scan ranges за один запуск.
- Проверить, что JSON и TXT baseline создаются в RouterOS Files и содержат одинаковый набор устройств.
- Проверить, что каждое устройство имеет MAC как основной идентификатор, если MAC доступен.
- Проверить, что устройство с изменившимся IP в будущем может быть сопоставлено по MAC.
- Проверить unknown vendor: устройство остается в baseline, даже если OUI не распознан.
- Проверить partial scan: timeout/error по одной подсети не ломает экспорт всего baseline.

## Assumptions

- MVP ориентирован на MikroTik RB960PGS / hEX PoE и RouterOS v7.
- NetDoctor не меняет оборудование клиента и не требует установки ПО на ноутбук.
- Роутер хранит данные только временно во время выполнения и до выгрузки файлов.
- Постоянное хранилище customer profiles, baselines, reports и annotations находится на ноутбуке.
- Интернет не нужен ни для сканирования, ни для vendor recognition.
