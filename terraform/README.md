# Настройки Devopskr4

Для практик 13 и 16 используется один ресурс и один локальный state. Репозиторий уже существовал, поэтому его импортируют. Не запускайте создание второго экземпляра. Удаление ресурса блокирует prevent_destroy. Провайдер 6.7.5 выбран после ошибки InternalValidate на 6.7.2.

Из этого каталога на компьютере с Terraform и авторизованным GitHub CLI выполните при первом подключении следующие команды.

~~~bash
umask 077
cp terraform.tfvars.example terraform.tfvars
export GITHUB_TOKEN="$(gh auth token)"
terraform init
terraform fmt -check
terraform validate
terraform state list
~~~

Если state ещё нет, выполните один раз terraform import github_repository.lab Devopskr4. При наличии исходного state используйте его, без повторного импорта. Никогда не загружайте state, tfvars и планы в репозиторий.

~~~bash
terraform plan -detailed-exitcode -out=lab.tfplan
terraform show lab.tfplan
~~~

Код 0 означает отсутствие изменений, 1 — ошибку, 2 — наличие изменений. Для учебного восстановления допустима только ожидаемая правка описания. После проверки примените terraform apply lab.tfplan и проверьте повторный план.

## Необязательные ресурсы ПР 13

Для предварительного просмотра создайте локальный план с фиктивными параметрами. Его нельзя применять. По умолчанию дополнительная защита ветки, приглашение и webhook выключены.

~~~bash
terraform plan -var=enable_review=true -var=collaborator_login=example-reviewer \
  -var=enable_webhook=true -var=webhook_url=https://example.invalid/events \
  -var=webhook_active=true
~~~

План не отправляет приглашения и события. Статус доставки и фактическое одобрение можно подтвердить только после отдельного подключения согласованных участников и адреса.
