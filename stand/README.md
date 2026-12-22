# Стенд лабораторной работы №6

**Сервер:** ВМ VirtualBox `deb2`, снимок `before_lab6`, Debian GNU/Linux 13 (trixie) 13.8, адрес Host-Only `192.168.56.108/24` (enp0s8), NAT для установки пакетов (enp0s3)
**Рабочее место / SSH-клиент:** командная строка Windows (`cmd`), OpenSSH; адрес в сети Host-Only `192.168.56.1`, пользователь `dev`
**СУБД:** PostgreSQL 17.12 из репозитория Debian, кластер `17/main`; база `kindergarten`, схема `app`, таблица `app.lab6_demo`
**Доступ по SSH:** только разработчик `dev` (без прав root) и администратор (root); обычные работники SSH-доступ не имеют
**Все действия** выполнялись вручную отдельными командами в командной строке Windows (`cmd`) в SSH-сеансах с ВМ; bash-скрипты стенда не запускались; этап hardening не выполнялся.

## Условия УБИ.063 (внутренний разработчик, средний потенциал)

- Роль PostgreSQL `app_user` (приложение): `CONNECT`, `USAGE` на схему `app`, `SELECT/INSERT/UPDATE/DELETE` на `app.lab6_demo`, `USAGE/SELECT` на последовательности.
- Роль PostgreSQL `dev` (разработчик): `CONNECT`, `USAGE/CREATE` на схему `app`, `SELECT` и `TRIGGER` на `app.lab6_demo`; **нет** прав `DROP`, `DELETE`, `UPDATE`, `INSERT`.
- Пользователь ОС `dev` имеет SSH-ключ ed25519; вход из командной строки Windows (`ssh dev@192.168.56.108`) без прав root.
- Реализация: с АРМ по SSH `dev` проверяет права (`DROP TABLE`/`DELETE` отклоняются), создаёт функцию `app.lab6_tamper()` и `BEFORE INSERT`-триггер `lab6_tamper`; штатная вставка записи ролью `app_user` приводит к подмене поля `note`.

## Условия УБИ.122 (внутренний разработчик, средний потенциал)

- Пользователь ОС `dev` (uid=1001, не входит в группу sudo).
- Служебный скрипт `/usr/local/bin/lab6-diag.sh` принадлежит `dev:dev`, режим 755.
- Защищённый файл `/root/lab6_root_flag.txt` (режим 600, владелец root).
- Правило `/etc/sudoers.d/lab6-escalate`: `dev ALL=(root) NOPASSWD: /usr/local/bin/lab6-diag.sh`.
- Реализация: `dev` находит правило через `sudo -l`, подменяет скрипт, добавляет `@reboot` в crontab, запускает `sudo -n /usr/local/bin/lab6-diag.sh`, получает `uid=0`, читает `/root/lab6_root_flag.txt` и копирует `/etc/shadow`.

## Журналирование

- PostgreSQL: `log_connections=on`, `log_disconnections=on`, `log_statement='all'`, журнал `/var/log/postgresql/postgresql-17-main.log`.
- Auditd: ключи `lab6_identity`, `lab6_sudo`, `lab6_bin`, `lab6_flag`, `lab6_pg`.
- Сохранённые журналы и конфигурации - в `../artifacts/logs/ubi063/` и `../artifacts/logs/ubi122/`; архивы - в `../artifacts/archives/`.

Безопасные ограничения: стенд изолированный, реальные ПДн и реальные адреса организации не используются; лабораторные пароли и ключи в боевых системах применять запрещено.

Подробные последовательности команд: `../UBI063/команды.md` и `../UBI122/команды.md`.
