variable "aws_region" {
  description = "AWS region for the local deployment"
  type        = string
  default     = "us-east-1"
}

variable "database_name" {
  description = "The name of the PostgreSQL database"
  type        = string
  default     = "cloudlabdb"
}

variable "db_username" {
  description = "Username for the database admin"
  type = string
  default = "admin"
}

variable "secret_name" {
  description = "The name of the secret in Secrets Manager"
  type        = string
  default     = "prod-db-password-v1"
}