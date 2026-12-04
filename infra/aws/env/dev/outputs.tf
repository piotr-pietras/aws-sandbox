output "main_ec2_instance_id" {
  description = "ID of the dev EC2 instance"
  value       = module.main_ec2.instance_id
}

output "main_ec2_public_ip" {
  description = "Public IP of the dev EC2 instance"
  value       = module.main_ec2.public_ip
}
