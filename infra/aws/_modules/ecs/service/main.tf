# TODO: Jump to topic of vpc and subnets
data "aws_subnets" "default" {
  filter {
    name   = "default-for-az"
    values = ["true"]
  }
}


resource "aws_ecs_service" "this" {
  name            = "${var.name}"
  cluster         = var.cluster_id
  task_definition = var.task_definition_arn

  desired_count = 1
  launch_type   = "FARGATE"

  network_configuration {
    subnets          = data.aws_subnets.default.ids
    assign_public_ip = true
  }
}