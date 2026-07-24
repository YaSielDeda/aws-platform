# output "instance_hostname" {
#   # value       = aws_instance.app_server.private_dns
#   value = { for key, instance in aws_instance.app_server : key => instance.private_dns }
#   description = "Private DNS name of the EC2 instance."
# }

output "instance_ids" {
  value = { for k, v in aws_instance.app_server : k => v.id }
  description = "Instance IDs of the EC2 instances."
}

output "worker_instance_ids" {
  value = { for k, v in aws_instance.app_server : k => v.id if startswith(k, "worker") }
  description = "Instance IDs of the worker EC2 instances."
}

output "instance_hostname" {
  # value       = aws_instance.app_server.private_dns
  value = { for key, instance in aws_instance.app_server : key => instance.public_dns }
  description = "Public DNS name of the EC2 instance."
}

output "k8s_nodes" {
  value = { for k, v in aws_instance.app_server : k => v.id }
}