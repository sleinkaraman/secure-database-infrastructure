resource "aws_secretsmanager_secret" "app_secret" {
  name = "app-backend-api-key"
}

resource "aws_secretsmanager_secret_version" "app_secret_val" {
  secret_id = aws_secretsmanager_secret.app_secret.id
  secret_string = "Selin-Cloud-Secret-2026"
}

resource "aws_dynamodb_table" "app_table" {
  name = "CloudLabOrders"
  billing_mode = "PAY_PER_REQUEST"
  hash_key = "OrderId"

  attribute {
    name = "OrderId"
    type = "S"
  }
}