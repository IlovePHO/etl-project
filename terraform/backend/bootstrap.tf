provider "aws" {
  region = "ap-northeast-1"
}

resource "aws_s3_bucket" "tf_state" {
  bucket = "etl-project-terraform-state"
  acl    = "private"
  versioning { enabled = true }
}

resource "aws_dynamodb_table" "tf_lock" {
  name         = "etl-project-terraform-lock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}
