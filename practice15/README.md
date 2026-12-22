# Практика 15 · GitOps

Учебный контекст k3d-devops15, один узел K3s v1.35.9-k3s1, Argo CD v3.6.1, Nginx 1.31.10-alpine. Для первого запуска из корня репозитория в выделенном кластере с установленным Argo CD выполните следующие команды.

~~~bash
kubectl --context k3d-devops15 create namespace devops-demo
kubectl --context k3d-devops15 -n devops-demo apply --dry-run=server -f practice15/k8s
kubectl --context k3d-devops15 apply -f practice15/argocd/application.yml
kubectl --context k3d-devops15 -n argocd get application demo-web
kubectl --context k3d-devops15 -n devops-demo get deploy,rs,pods,svc
kubectl --context k3d-devops15 -n devops-demo exec deployment/demo-web -- wget -qO- http://demo-web/
~~~

Изменения версий выполняются коммитом в practice15/k8s. Argo CD применяет изменения и восстанавливает число реплик при ручном масштабировании. Откат неудачного обновления выполняется через git revert.
