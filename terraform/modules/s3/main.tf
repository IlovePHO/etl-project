resource "random_id" "suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "data_bucket" {
  bucket = "${var.project}-data-${random_id.suffix.hex}"
  acl    = "private"
  versioning { enabled = true }

  lifecycle_rule {
    id      = "archive"
    enabled = true
    transition {
      days          = 30
      storage_class = "GLACIER"
    }
  }
}

output "bucket_name" {
  value = aws_s3_bucket.data_bucket.bucket
}
