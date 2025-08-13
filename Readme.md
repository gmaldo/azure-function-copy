# Objetivos

Terraform como IaC

Dos Storage Accounts (buckets)

Una Azure Function App en Python

Lógica para copiar automáticamente archivos del origen al destino cuando llegue un nuevo archivo.

# Requisitos previos

Instalar:

Azure CLI

Terraform

Python

Azure Functions Core Tools

# Autenticarse en Azure

az login

# Estructura del Proyecto

azure-function-copy/
├── terraform/
│ ├── main.tf
│ ├── variables.tf
│ ├── outputs.tf
├── function/
│ ├── BlobTriggerFunction/
│ │ ├── **init**.py
│ │ ├── function.json
│ ├── requirements.txt
│ ├── host.json

# Terraform – Infraestructura

Ver carpeta terraform

# Lógica de Azure Function (Python)

Ver carpeta function

# Despliegue

## Configuración

1. Copia el archivo de variables de ejemplo y configura tus valores:

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
```

2. Edita `terraform.tfvars` con tus valores específicos:
   - `azure_suscription_id`: Tu ID de suscripción de Azure
   - `resource_group_name`: Nombre de tu resource group existente

## Ejecutar Terraform

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

# Empaquetar/Publicar la Azure Function

cd ../function
func azure functionapp publish func-copy-12345 --python
