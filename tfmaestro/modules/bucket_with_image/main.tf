# 1. Ten blok DEFINIUJE bucket i nadaje mu lokalną nazwę "image_bucket"
resource "aws_s3_bucket" "image_bucket" {
  bucket = var.bucket_name
}

# 2. Ten blok ODWOŁUJE SIĘ do bucketu, używając tej samej nazwy "image_bucket"
resource "aws_s3_object" "image" {
  bucket       = aws_s3_bucket.image_bucket.id # <-- Ta linia musi pasować do nazwy z bloku powyżej
  key          = var.image_key
  source       = "${path.module}/files/${var.image_filename}"
  content_type = var.image_content_type

  etag = filemd5("${path.module}/files/${var.image_filename}")
}