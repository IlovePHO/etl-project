variable "project" {}
variable "db_username" {}
variable "db_password" {}
variable "public_access" { default = true }

resource "aws_db_instance" "mysql" {
  allocated_storage    = 20
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"
  name                 = "${var.project}_db"
  username             = var.db_username
  password             = var.db_password
  skip_final_snapshot  = true
  publicly_accessible  = var.public_access
}

output "rds_endpoint" {
  value = aws_db_instance.mysql.endpoint
}
