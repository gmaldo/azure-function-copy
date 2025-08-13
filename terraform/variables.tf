variable "azure_suscription_id"{
    description = "Valor de suscripcion de Azure"
    type        = string
}
variable "resource_group_name" {
  description = "Nombre del resource group existente"
  type        = string
}

variable "origin_container_name" {
  description = "Nombre del contenedor origen"
  type        = string
  default     = "origen"
}

variable "destination_container_name" {
  description = "Nombre del contenedor destino"
  type        = string
  default     = "destino"
}

variable "storage_account_tier" {
  description = "Tier de las storage accounts"
  type        = string
  default     = "Standard"
}

variable "storage_replication_type" {
  description = "Tipo de replicación de las storage accounts"
  type        = string
  default     = "LRS"
}

variable "container_access_type" {
  description = "Tipo de acceso de los contenedores"
  type        = string
  default     = "private"
}

variable "service_plan_name" {
  description = "Nombre del service plan"
  type        = string
  default     = "function-copy-plan"
}

variable "service_plan_os_type" {
  description = "Tipo de OS del service plan"
  type        = string
  default     = "Linux"
}

variable "service_plan_sku" {
  description = "SKU del service plan"
  type        = string
  default     = "Y1"
}

variable "python_version" {
  description = "Versión de Python para la Function App"
  type        = string
  default     = "3.11"
}

variable "function_app_prefix" {
  description = "Prefijo para el nombre de la Function App"
  type        = string
  default     = "func-copy"
}

variable "storage_origin_prefix" {
  description = "Prefijo para el nombre de la storage account origen"
  type        = string
  default     = "storageorigin"
}

variable "storage_dest_prefix" {
  description = "Prefijo para el nombre de la storage account destino"
  type        = string
  default     = "storagedest"
}

variable "functions_worker_runtime" {
  description = "Runtime de las Azure Functions"
  type        = string
  default     = "python"
}

variable "random_min" {
  description = "Valor mínimo para el número aleatorio"
  type        = number
  default     = 10000
}

variable "random_max" {
  description = "Valor máximo para el número aleatorio"
  type        = number
  default     = 99999
}