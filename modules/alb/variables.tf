variable "public_subnets" {
  type        = list(string)
}

variable "vpc_id" {
  type        = string
}

variable "zone_id" {
  type        = string
}

variable "instance_ids" {
  type        = map(string)
  default     = {}
}
