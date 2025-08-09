variable "project" {}
variable "service_name" {}

resource "aws_ecr_repository" "repo" {
  name = "${var.project}-${var.service_name}"
}

output "ecr_url" {
  value = aws_ecr_repository.repo.repository_url
}
