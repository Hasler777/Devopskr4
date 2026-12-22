# Практика 14 · Мониторинг Ubuntu Server

Запускайте только на отдельной учебной Linux-ВМ с Docker Engine. cAdvisor требует привилегий и доступа к ресурсам хоста. Все сетевые службы используют loopback ВМ, demo не имеет сети.

Перейдите в каталог monitoring с конфигурацией. Ограничьте доступ к каталогу правами 700. На первом запуске подготовьте файл пароля с доступом из контейнера Grafana. Не перезаписывайте его при обновлении.

~~~bash
chmod 700 .
(umask 077 && set -C && openssl rand -hex 24 > .grafana_admin)
chmod 444 .grafana_admin
docker compose config -q
docker compose run --rm --no-deps --entrypoint /bin/promtool prometheus check config /etc/prometheus/prometheus.yml
docker compose up -d
docker compose ps
~~~

Пробросьте 3000 и 9090 через SSH на локальный компьютер. Откройте Grafana, войдите как admin с локальным паролем и импортируйте dashboard.json. Источник prometheus-lab подключён автоматически. Убедитесь, что три цели доступны и есть ряд monitoring-demo. После проверки выполните docker compose down без удаления томов. История хранится в томе Prometheus, конфигурация панелей — в томе Grafana.
