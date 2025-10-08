# Definicja zasobu - obiekt (plik) w S3
resource "aws_s3_object" "image" {
  bucket       = aws_s3_bucket.image_bucket.id
  key          = var.image_key
  # ZMIANA: Budujemy ścieżkę wewnątrz modułu
  source       = "${path.module}/files/${var.image_filename}"
  content_type = var.image_content_type

  # ZMIANA: Etag też musi używać nowej, poprawnej ścieżki
  etag = filemd5("${path.module}/files/${var.image_filename}")
}