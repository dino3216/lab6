# Стенд лабораторной работы №6

**Сервер:** ВМ VirtualBox `deb2`, снимок `before_lab6`, Debian GNU/Linux 13 (trixie) 13.8, адрес Host-Only `192.168.56.108/24` (enp0s8), NAT для установки пакетов (enp0s3)
**Рабочее место / SSH-клиент:** командная строка Windows (`cmd`), OpenSSH; адрес в сети Host-Only `192.168.56.1`
**СУБД:** PostgreSQL 17.12 из репозитория Debian, кластер `17/main`
**Доступ по SSH:** учётная запись администратора `sysadmin` (uid=2000, группа sudo; привилегированные команды через `sudo`, на стенде NOPASSWD) для УБИ.086 и подготовки стенда; учётная запись разработчика `developer` (uid=1001, без прав root) для УБИ.122; прямой SSH-вход `root` запрещён (`PermitRootLogin no`)
**Все действия** выполнялись вручную отдельными командами в командной строке Windows (`cmd`) в SSH-сеансах с ВМ; bash-скрипты стенда не запускались; этап hardening не выполнялся.

## Условия УБИ.122 (штатный разработчик, Н3)

- Учётная запись ОС `developer` (uid=1001), не входит в группу sudo; SSH-доступ по ключу.
- Служебный скрипт `/usr/local/bin/lab6-diag.sh` принадлежит `developer:developer`, режим 755.
- Защищённый файл `/root/lab6_root_flag.txt` (режим 600, владелец root).
- Правило `/etc/sudoers.d/lab6-escalate`: `developer ALL=(root) NOPASSWD: /usr/local/bin/lab6-diag.sh`.
- Реализация: `developer` подменяет скрипт, добавляет `@reboot` в crontab, запускает `sudo -n /usr/local/bin/lab6-diag.sh`, получает `uid=0`, читает `/root/lab6_root_flag.txt` и копирует `/etc/shadow`.

## Условия УБИ.086 (системный администратор, Н2)

- SSH-доступ учётной записи администратора `sysadmin` (uid=2000, группа sudo) из командной строки Windows; привилегированные команды выполняются через `sudo` (на стенде настроен NOPASSWD); прямой SSH-вход `root` запрещён (`PermitRootLogin no`).
- Целевая учётная запись ОС `operator` (uid=1001, gid=37, `/home/operator`), начальный пароль `Lab6OldPass!`, пустой `authorized_keys`.
- Целевая роль PostgreSQL `lab6_operator` с входом по паролю, начальный пароль `Lab6OldDbPass!`.
- Реализация: `sysadmin` через `sudo` собирает идентификационную информацию, очищает историю команд, заменяет хэш пароля `operator` в `/etc/shadow`, добавляет SSH-ключ в `authorized_keys`, меняет пароль роли `lab6_operator`; проверяет вход под `operator` и подключение к PostgreSQL под `lab6_operator`.

## Журналирование

- PostgreSQL: `log_connections=on`, `log_disconnections=on`, `log_statement='all'`, журнал `/var/log/postgresql/postgresql-17-main.log`.
- Auditd: ключи `lab6_identity`, `lab6_sudo`, `lab6_bin`, `lab6_pg`, `lab6_flag`, `lab6_auth`.
- Сохранённые журналы и конфигурации - в `../artifacts/logs/ubi086/` и `../artifacts/logs/ubi122/`; архивы - в `../artifacts/archives/`.

Безопасные ограничения: стенд изолированный, реальные ПДн и реальные адреса организации не используются; лабораторные пароли и ключи в боевых системах применять запрещено.

Подробные последовательности команд: `../UBI086/команды.md` и `../UBI122/команды.md`.
