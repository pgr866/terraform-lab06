# *** YOUR CODE HERE ***
# Definir 3 variables
# * gcp_username inicializada con el nombre de usuario en GCP
# * gcp_project inicializada con el nombre del proyecto en GCP
# * gcp_bucket_name inicializada con el nombre del bucket a crear en Google Storage
# **********************

# *** YOUR CODE HERE ***
# Definir 3 variables
# * gcp_username inicializada con el nombre de usuario en GCP
# * gcp_project inicializada con el nombre del proyecto en GCP
# * gcp_bucket_name inicializada con el nombre del bucket a crear en Google Storage
# **********************

# Nombre de usuario de GCP
variable "gcp_username" {
  description = "Nombre de usuario en Google Cloud"
  type        = string
  default     = "pgr866"
}

# Proyecto de GCP donde se creará el bucket
variable "gcp_project" {
  description = "ID del proyecto de Google Cloud"
  type        = string
  default     = "cc2025-pgr866"
}

# Nombre del bucket a crear
variable "gcp_bucket_name" {
  description = "Nombre del bucket de Google Storage"
  type        = string
  default     = "bucket-pgr866"
}
