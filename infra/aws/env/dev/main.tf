provider "aws" {
  region = "eu-north-1"
}

module "backend_main_ecr" {
  source = "../../_modules/ecr"

  repository_name = "backend_main"
}

module "dev_ecs_cluster" {
  source = "../../_modules/ecs/cluster"

  name = "dev"
}

module "ecs_execution" {
  source = "../../_modules/roles/ecs_execution"

  name = "ecs-execution"
}

resource "aws_ecs_task_definition" "backend_main_ecs_task" {
  family                   = "backend_main"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"

  cpu    = "256"
  memory = "512"

  execution_role_arn = module.ecs_execution.role_arn

  container_definitions = jsonencode([
    {
      name      = "backend_main"
      image     = "${module.backend_main_ecr.repository_url}:latest"
      essential = true

      portMappings = [
        {
          containerPort = 3000
          protocol      = "tcp"
        }
      ]
    }
  ])
}

module "dev_ecs_service" {
  source = "../../_modules/ecs/service"

  name = "aws-sandbox"
  cluster_id = module.dev_ecs_cluster.cluster_id
  task_definition_arn = aws_ecs_task_definition.backend_main_ecs_task.arn
}

module "github_oidc" {
  source = "../../_modules/github_oidc"

  github_org         = "piotr-pietras"
  github_org_id      = "80528901"
  github_repo        = "aws-sandbox"
  github_repo_id     = "1482107117"
  ecr_repository_arn = module.backend_main_ecr.repository_arn
}