output "role_arn" {
  description = "ARN of the ECS task execution role"
  value       = aws_iam_role.this.arn
}

output "role_name" {
  description = "Name of the ECS task execution role"
  value       = aws_iam_role.this.name
}
