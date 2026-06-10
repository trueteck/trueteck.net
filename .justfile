set dotenv-load

[script]
[working-directory: "infra/bootstrap"]
boot-infra:
	terraform init -upgrade
	terraform apply -var-file=vars.tfvars

[script]
[working-directory: "infra/bootstrap"]
boot-infra-dryrun:
	terraform init -upgrade
	terraform plan -var-file=vars.tfvars

[script]
[working-directory: "infra/live"]
live:
	terraform init -upgrade
	terraform apply -var-file=vars.tfvars

[script]
[working-directory: "infra/live"]
live-dryrun:
	terraform init -upgrade
	terraform plan -var-file=vars.tfvars

[script]
[working-directory: "infra/live"]
live-destroy:
	terraform destroy -var-file=vars.tfvars

deploy:
  bunx wrangler pages deploy
