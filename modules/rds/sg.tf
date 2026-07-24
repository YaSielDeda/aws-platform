resource "aws_security_group" "postgres" {
  name   = "dev-postgres-sg"
  vpc_id = var.vpc_id

  dynamic "ingress" {
    for_each = var.k8s_nodes != "" ? [1] : []

    content {
      from_port   = 5432
      to_port     = 5432
      protocol    = "tcp"
      security_groups = [var.k8s_nodes]
    }
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}