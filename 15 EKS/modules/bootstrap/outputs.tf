output "bucket_name" {
  description = "bucket"
  value       = aws_s3_bucket.terraform_state.id
}

output "dynamodb_table_name" {
  description = "Nazwa tabeli DynamoDB"
  value       = aws_dynamodb_table.terraform_state_lock.name
}