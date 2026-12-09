variable "github_org" {
  description = "GitHub organization"
  type        = string
  default     = "piotr-pietras"
}

variable "github_org_id" {
  description = "GitHub organization numeric id. Repositories created on or after 15 July 2026 put this in the OIDC subject."
  type        = string
  default     = "80528901"
}

variable "github_repo" {
  description = "GitHub repository"
  type        = string
  default     = "aws-sandbox"
}

variable "github_repo_id" {
  description = "GitHub repository numeric id. Repositories created on or after 15 July 2026 put this in the OIDC subject."
  type        = string
  default     = "1482107117"
}

variable "ecr_repository_arn" {
  description = "ECR repository the GitHub Actions role may push to"
  type        = string
}