# Артефакты выполнения

- `screenshots/` - 23 скриншота всех шагов с ВМ Debian 13 (описание - в `../СПИСОК_СКРИНШОТОВ.md`).
- `logs/ubi063/` - журналы и конфигурации для УБИ.063:
  - `auth.log`, `syslog`, `ufw.log`, `audit.log`, `cron.log`, `kern.log`, `user.log`;
  - `postgresql/postgresql-17-main.log`;
  - `journal/journalctl_services.txt`, `journalctl_boot_full.txt`;
  - `configs/` - конфигурация PostgreSQL, `interfaces`, `passwd`, `group`.
- `logs/ubi122/` - журналы и конфигурации для УБИ.122 в аналогичном составе; дополнительно в `configs/` - `lab6-escalate`, `lab6-diag.sh`.
- `archives/lab6_ubi063_logs.tar.gz` - архив журналов, конфигураций и УБИ.063 (40153 байта).
- `archives/lab6_ubi122_logs.tar.gz` - архив журналов, конфигураций и УБИ.122 (21608 байт).
- `ubi122_shadow_copy.txt` - копия `/etc/shadow`, полученная через подменённый скрипт с правами root (УБИ.122, Т10).
