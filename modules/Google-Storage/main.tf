# *** YOUR CODE HERE ***
# Crear un recurso google_storage_bucket para almacenar imágenes en Google Storage
#
# Crear en el bucket anterior dos recursos google_storage_bucket_object
# (uno para cada imagen de la carpeta ./images)
# Configurar la propiedad source desde la raíz del proyecto (./images/<imagen.jpg>)
#
# Definir una regla de acceso para objeto creado de forma que sea público 
# Configurar google_storage_object_access_control así
#   role   = "READER"
#   entity = "allUsers"
# **********************  

# -----------------------------
# 1. Crear el bucket
# -----------------------------
resource "google_storage_bucket" "bucket" {
  name          = var.gcp_bucket_name
  location      = "US"
  force_destroy = true

  labels = {
    owner = var.gcp_username
  }
}

# -----------------------------
# 2. Subir las imágenes
# -----------------------------
resource "google_storage_bucket_object" "img1" {
  name   = "el_enigma_de_la_habitacion_622.jpg"
  bucket = google_storage_bucket.bucket.name
  source = "${path.root}/images/el_enigma_de_la_habitacion_622.jpg"
}

resource "google_storage_bucket_object" "img2" {
  name   = "una_historia_de_espana.jpg"
  bucket = google_storage_bucket.bucket.name
  source = "${path.root}/images/una_historia_de_espana.jpg"
}

# -----------------------------
# 3. Hacer públicas las imágenes
# -----------------------------
resource "google_storage_object_access_control" "img1_acl" {
  bucket = google_storage_bucket.bucket.name
  object = google_storage_bucket_object.img1.name

  role   = "READER"
  entity = "allUsers"
}

resource "google_storage_object_access_control" "img2_acl" {
  bucket = google_storage_bucket.bucket.name
  object = google_storage_bucket_object.img2.name

  role   = "READER"
  entity = "allUsers"
}
