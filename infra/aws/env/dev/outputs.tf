output "backend_ecr_repository_url" {
  description = "ECR repository URL for the backend image"
  value       = module.backend_main_ecr.repository_url
}

output "github_oidc_role_name" {
  description = "Name of the GitHub OIDC role"
  value       = module.github_oidc.github_actions_role_name
}

output "github_oidc_role_arn" {
  description = "ARN of the GitHub OIDC role"
  value       = module.github_oidc.github_actions_role_arn
}