output "s3_bucket" {
  value = module.s3.bucket_name
}

output "rds_endpoint" {
  value = module.rds.rds_endpoint
}

output "airflow_ecr" {
  value = module.airflow_ecr.ecr_url
}
