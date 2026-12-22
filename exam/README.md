# Контрольная работа 4 · Terraform, GitOps и наблюдаемость

Ресурс GitHub импортирован в общий проект terraform. У контрольной отдельные каталоги и namespace devops16. Application exam-web читает только exam/k8s. Метрики собирает отдельная пара Prometheus и Grafana. Для мониторинга подготовлен собственный манифест по описанию задания.

## Подготовка

Только для выделенного одноузлового кластера k3d-devops15 с Argo CD. Чтение nodes/proxy даёт расширенный доступ к kubelet указанного узла. Не переносите роль в рабочие кластеры. Команды выполняются из корня репозитория.

~~~bash
kubectl config use-context k3d-devops15
kubectl get nodes
kubectl create namespace monitoring16
kubectl -n monitoring16 create secret generic grafana-local --from-file=password="$HOME/.devops16-grafana"
kubectl apply -f exam/monitoring/DEV_16_monitoring.yml
kubectl create namespace devops16
kubectl -n devops16 apply --dry-run=server -f exam/k8s
kubectl apply -f exam/argocd/application.yml
kubectl -n argocd get application exam-web
kubectl -n devops16 get deploy,rs,po,svc
kubectl -n devops16 exec deployment/demo-web -- wget -qO- http://demo-web/
~~~

Перед созданием Secret подготовьте закрытый файл .devops16-grafana с уникальным паролем без завершающего перевода строки вне репозитория. Namespace и Secret создаются по одному разу. Для просмотра откройте два локальных проброса в отдельных терминалах.

~~~bash
kubectl -n monitoring16 port-forward --address 127.0.0.1 svc/prometheus 9090:9090
kubectl -n monitoring16 port-forward --address 127.0.0.1 svc/grafana 3000:3000
~~~

Проверьте up{job="kubelet"} в Prometheus, импортируйте exam/monitoring/dashboard.json в Grafana и дождитесь нескольких измерений. Для выпуска меняйте только Deployment в Git. Проверяйте совпадение SHA приложения и коммита, имена Pod и ответ HTTP. У обоих серверов тома emptyDir, поэтому при удалении Pod история и настройки пропадут. JSON сохраняет структуру панелей.
