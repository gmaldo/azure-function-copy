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

```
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
```

# Infraestructura en Azure

Este proyecto despliega la siguiente infraestructura en Azure:

## Recursos Creados

### 🗄️ **Storage Accounts (2)**

- **Storage Account Origen**: `storageorigin[número-aleatorio]`
  - Tier: Standard
  - Replicación: LRS (Locally Redundant Storage)
  - Container: `origen` (privado)
- **Storage Account Destino**: `storagedest[número-aleatorio]`
  - Tier: Standard
  - Replicación: LRS (Locally Redundant Storage)
  - Container: `destino` (privado)

### ⚡ **Azure Function App**

- **Service Plan**: `function-copy-plan`

  - Tipo: Consumption Plan (Y1 SKU)
  - OS: Linux
  - Escalado automático y pago por uso

- **Function App**: `func-copy-[número-aleatorio]`
  - Runtime: Python 3.11
  - Identidad: System Assigned Managed Identity
  - Trigger: Blob Storage (automático cuando se sube archivo)

### 🔗 **Conectividad**

- La Function App se conecta automáticamente a ambos storage accounts
- Variables de entorno configuradas para acceso a containers origen y destino
- Connection strings y access keys gestionadas automáticamente

## Flujo de Funcionamiento

1. **Subida de archivo** → Container `origen` en Storage Account origen
2. **Trigger automático** → Azure Function detecta el nuevo blob
3. **Procesamiento** → Function lee el archivo del container origen
4. **Copia** → Function escribe el archivo al container `destino`
5. **Log** → Registro de la operación exitosa

# Lógica de Azure Function (Python)

La Azure Function copia automáticamente archivos del container origen al destino.

## Funcionamiento

```python
def main(myblob: func.InputStream):
    name = myblob.name.split('/')[-1]  # Extrae nombre del archivo

    # Configuración desde variables de entorno
    dest_connection = os.getenv("DESTINATION_CONNECTION")
    dest_container = os.getenv("DESTINATION_CONTAINER")

    # Cliente y copia del archivo
    dest_client = BlobServiceClient.from_connection_string(dest_connection)
    dest_blob = dest_client.get_blob_client(container=dest_container, blob=name)
    dest_blob.upload_blob(myblob.read(), overwrite=True)

    logging.info(f"Archivo {name} copiado correctamente.")
```

**Proceso:**

1. **Trigger**: Se activa automáticamente cuando se sube un archivo al container `origen`
2. **Lectura**: Obtiene el archivo del blob de entrada
3. **Conexión**: Se conecta al storage de destino usando variables de entorno
4. **Copia**: Transfiere el archivo al container `destino`
5. **Log**: Registra la operación exitosa

**Dependencias:** `azure-functions`, `azure-storage-blob`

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
