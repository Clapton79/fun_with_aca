#!/bin/sh
set -eu

echo "========================TERRAFORM VERSION========================"
terraform --version
echo "========================AZURE CLI VERSION========================"
az --version
echo "========================CURRENT DIRECTORY========================"
pwd
ls -la
echo "========================ENVIRONMENT VARIABLES========================"
env
echo "========================END OF ENVIRONMENT VARIABLES========================" 



TF_DIR="${TF_DIR:-/workspace}"
TF_ACTION="${TF_ACTION:-plan}"

echo "==> Azure login (managed identity)"
az login --identity --client-id "$ARM_CLIENT_ID" --output none
az account show --query "{subscription:id, tenant:tenantId, user:user.name}" -o table

echo "==> Versions"
terraform version
az version -o tsv --query '"azure-cli"'

if [ "${DEBUG_ENV:-0}" = "1" ]; then
  echo "==> Environment"
  env | grep -v -E 'IDENTITY_HEADER|MSI_SECRET' | sort
fi

cd "$TF_DIR"
echo "==> terraform init (in $(pwd))"
terraform init -input=false

case "$TF_ACTION" in
  plan)
    terraform plan -input=false
    ;;
  apply)
    terraform apply -input=false -auto-approve
    ;;
  destroy)
    terraform destroy -input=false -auto-approve
    ;;
  *)
    echo "Unknown TF_ACTION '$TF_ACTION' (use plan, apply or destroy)" >&2
    exit 2
    ;;
esac