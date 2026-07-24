variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "The EC2 instance's type."
}

variable "instance_name" {
  type        = string
  default     = "learn-terraform"
  description = "Value of the EC2 instance's Name tag."
}

variable "private_subnets" {
  type        = list(string)
}

variable "public_subnets" {
  type        = list(string)
}

variable "vpc_id" {
  type        = string
}

variable "default_security_group_id" {
  type        = string
}

variable "alb_security_group_id" {
  type        = string
  default     = ""
}

