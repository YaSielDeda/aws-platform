variable "region" {
  type    = string
  default = "eu-north-1"
}

variable enable_k8s {
  type        = bool
  default     = false
  description = "creates 3 ec2 instances for k8s cluster"
}

variable enable_rds {
  type        = bool
  default     = false
  description = "creates rds"
}

variable db_password {
  type        = string
  default     = ""
}

variable "alb_certificate_arn" {
  type        = string
  default     = ""
  description = "ACM certificate ARN for ALB (must be in eu-north-1)"
}
