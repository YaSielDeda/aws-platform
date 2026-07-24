output "alb_dns_name" {
  value       = aws_lb.main.dns_name
  description = "DNS name of the ALB"
}

output "security_group_id" {
  value = aws_security_group.alb.id
}