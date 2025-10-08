# MODUŁ 1: Istniejący moduł do strony statycznej
module "static_site" { # Zmieniono nazwę z "bucket" na bardziej opisową
  source = "../../modules/bucket/"

  bucket_name      = var.site_bucket_name # Używamy dedykowanej zmiennej
  force_destroy    = var.site_force_destroy
  versioning       = var.site_versioning
  main_page_suffix = "index.html"
  not_found_page   = "404.html"
  # Usunięto region, ponieważ powinien być zdefiniowany w providerze
}

# MODUŁ 2: Nowy moduł do wgrywania obrazka
module "image_bucket" {
  source = "./modules/bucket_with_image"

  bucket_name      = var.image_bucket_name
  image_key        = var.image_key
  # ZMIANA: Przekazujemy teraz tylko nazwę pliku, a nie całą ścieżkę
  image_filename   = var.image_filename
}