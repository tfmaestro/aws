# Zmienne dla modułu strony statycznej
variable "site_bucket_name" {
  description = "Nazwa bucketu dla strony statycznej."
  type        = string
}
variable "site_force_destroy" {
  description = "Czy zniszczyć bucket nawet jeśli nie jest pusty."
  type        = bool
  default     = false
}
variable "site_versioning" {
  description = "Czy włączyć wersjonowanie dla bucketu strony."
  type        = bool
  default     = false
}

# ZMIANA w zmiennych dla modułu z obrazkiem
variable "image_bucket_name" {
  description = "Nazwa bucketu na obrazki."
  type        = string
}
variable "image_key" {
  description = "Nazwa pliku obrazka w S3."
  type        = string
}
# USUNIĘTA ZMIENNA: image_source_path
variable "image_filename" {
  description = "Nazwa pliku obrazka do wgrania."
  type        = string
}

variable "environment" {
  description = "Type of environment"
  type        = string
}