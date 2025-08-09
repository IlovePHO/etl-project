variable "aws_region" {
  type    = string
  default = "ap-northeast-1"
}

variable "project" {
  type    = string
  default = "etl-project"
}

variable "db_username" {
  type    = string
  default = "admin"
}

variable "db_password" {
  type = string
}
