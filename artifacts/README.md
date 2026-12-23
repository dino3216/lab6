# Артефакты выполнения

- `screenshots/` - 23 скриншота из командной строки Windows (`cmd`) по SSH с ВМ Debian 13 (описание - в `../СПИСОК_СКРИНШОТОВ.md`).
- `logs/ubi086/` - журналы и конфигурации для УБИ.086:
  - `auth.log`, `syslog`, `ufw.log`, `audit.log`, `cron.log`, `kern.log`, `user.log`;
  - `postgresql/postgresql-17-main.log`;
  - `journal/journalctl_services.txt`, `journalctl_boot_full.txt`;
  - `configs/` - `shadow`, `passwd`, `group`, `interfaces`, `operator_authorized_keys`, `lab6_operator_key.pub`, конфигурация PostgreSQL.
- `logs/ubi122/` - журналы и конфигурации для УБИ.122 в аналогичном составе; дополнительно в `configs/` - `lab6-escalate`, `lab6-diag.sh`.
- `archives/lab6_ubi086_logs.tar.gz` - архив журналов и конфигураций УБИ.086 (51467 байт).
- `archives/lab6_ubi122_logs.tar.gz` - архив журналов и конфигураций УБИ.122 (53388 байт).
- `ubi122_shadow_copy.txt` - копия `/etc/shadow`, полученная через подменённый скрипт с правами root (УБИ.122, Т10).
