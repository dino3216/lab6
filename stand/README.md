# Стенд лабораторной работы №6

**Сервер:** ВМ VirtualBox `deb2`, снимок `before_lab6`, Debian GNU/Linux 13 (trixie) 13.8, адрес Host-Only `192.168.56.108/24` (enp0s8), NAT для установки пакетов (enp0s3)
**Рабочее место / SSH-клиент:** командная строка Windows (`cmd`), OpenSSH; адрес в сети Host-Only `192.168.56.1`
**СУБД:** PostgreSQL 17.12 из репозитория Debian, кластер `17/main`
**Доступ по SSH:** администратор (root) для УБИ.187; временная учётная запись наладчика `installer` для УБИ.122 (действия считаются выполняемыми с локальной консоли, вывод снят через SSH для наглядности)
**Все действия** выполнялись вручную отдельными командами в командной строке Windows (`cmd`) в SSH-сеансах с ВМ; bash-скрипты стенда не запускались; этап hardening не выполнялся.

## Условия УБИ.187 (системный администратор, Н2)

- Межсетевой экран UFW: активен, политика incoming `deny`, разрешён только OpenSSH.
- Подсистема аудита auditd: правила `lab6_identity`, `lab6_sudo`, `lab6_bin`, `lab6_pg`.
- Административный доступ (root) по SSH из командной строки Windows.
- Реализация: `ufw disable` (UFW -> inactive) и `auditctl -D` (правила auditd -> No rules).

## Условия УБИ.122 (временный наладчик, Н2)

- Временная учётная запись ОС `installer` (uid=1001).
- Служебный скрипт `/usr/local/bin/lab6-diag.sh` принадлежит `installer:installer`, режим 755.
- Защищённый файл `/root/lab6_root_flag.txt` (режим 600, владелец root).
- Правило `/etc/sudoers.d/lab6-escalate`: `installer ALL=(root) NOPASSWD: /usr/local/bin/lab6-diag.sh`.
- Реализация: `installer` подменяет скрипт, добавляет `@reboot` в crontab, запускает `sudo -n /usr/local/bin/lab6-diag.sh`, получает `uid=0`, читает `/root/lab6_root_flag.txt` и копирует `/etc/shadow`.

## Журналирование

- PostgreSQL: `log_connections=on`, `log_disconnections=on`, `log_statement='all'`, журнал `/var/log/postgresql/postgresql-17-main.log`.
- Auditd: ключи `lab6_identity`, `lab6_sudo`, `lab6_bin`, `lab6_pg`, `lab6_flag`.
- Сохранённые журналы и конфигурации - в `../artifacts/logs/ubi187/` и `../artifacts/logs/ubi122/`; архивы - в `../artifacts/archives/`.

Безопасные ограничения: стенд изолированный, реальные ПДн и реальные адреса организации не используются; лабораторные пароли и ключи в боевых системах применять запрещено.

Подробные последовательности команд: `../UBI187/команды.md` и `../UBI122/команды.md`.
