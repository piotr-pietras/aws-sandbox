output "main_ec2_instance_id" {
  description = "ID of the dev EC2 instance"
  value       = module.main_ec2.instance_id
}

output "main_ec2_public_ip" {
  description = "Public IP of the dev EC2 instance"
  value       = module.main_ec2.public_ip
}

output "backend_ecr_repository_url" {
  description = "ECR repository URL for the backend image"
  value       = module.backend_ecr.repository_url
}

output "github_oidc_role_name" {
  description = "Name of the GitHub OIDC role"
  value       = module.github_oidc.github_actions_role_name
}

output "github_oidc_role_arn" {
  description = "ARN of the GitHub OIDC role"
  value       = module.github_oidc.github_actions_role_arn
}