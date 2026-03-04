output "dynamodb_table_name" {
  value = aws_dynamodb_table.app_table.name
  description = "The name of the DynamoDB table"
}

output "secret_arn" {
  value = aws_secretsmanager_secret.app_secret.arn
  description = "The ARN of the secret in Secrets Manager"
}