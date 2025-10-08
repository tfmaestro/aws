variable "bucket_name" {
  description = "Globalnie unikalna nazwa dla bucketu S3."
  type        = string
}

variable "image_key" {
  description = "Nazwa (klucz) dla obiektu w S3, np. 'zdjecie.jpg'."
  type        = string
}

# USUNIĘTA ZMIENNA: image_source_path
# variable "image_source_path" { ... }

# NOWA ZMIENNA
variable "image_filename" {
  description = "Nazwa pliku obrazka znajdującego się w folderze 'files' tego modułu."
  type        = string
}

variable "image_content_type" {
  description = "Typ MIME wgrywanego pliku, np. image/jpeg lub image/png."
  type        = string
  default     = "image/jpeg"
}