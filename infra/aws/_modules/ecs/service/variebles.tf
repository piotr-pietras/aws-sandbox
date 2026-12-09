variable "name" {
  type        = string
  description = "The name of the service"
}

variable "cluster_id" {
  type        = string
  description = "The ID of the cluster"
}

variable "task_definition_arn" {
    type        = string
    description = "The ARN of the task definition"
}     