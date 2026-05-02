# Lab4 DevOps

## Файлы
- `service.sh` - bash-скрипт HTTP-сервера
- `lab4-service.service` - systemd unit
- `lab4-healthcheck.sh` - скрипт проверки health

## Установка
1. Скопировать service.sh в /opt/lab4-service/
2. Скопировать unit в /etc/systemd/system/
3. systemctl enable --now lab4-service
