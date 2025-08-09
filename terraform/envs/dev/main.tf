terraform {
  backend "s3" {
    bucket         = "etl-project-terraform-state"
    key            = "dev/terraform.tfstate"
    region         = "ap-northeast-1"
    dynamodb_table = "etl-project-terraform-lock"
    encrypt        = true
  }
}

provider "aws" {
  region = var.aws_region
}

module "s3" {
  source   = "../../modules/s3"
  project  = var.project
}

module "rds" {
  source        = "../../modules/rds"
  project       = var.project
  db_username   = var.db_username
  db_password   = var.db_password
  public_access = true
}

module "airflow_ecr" {
  source       = "../../modules/ecr"
  project      = var.project
  service_name = "airflow"
}
