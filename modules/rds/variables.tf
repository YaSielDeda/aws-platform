variable "k8s_nodes" {
  type        = string
}

variable "private_subnet_ids" {
  type        = list(string)
}

variable "vpc_id" {
  type        = string
}

variable "db_password" {
  type        = string
  default     = ""
  description = "description"
}
