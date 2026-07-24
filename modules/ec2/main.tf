variable "servers" {
  type = map(object({
    instance_type = string
    subnet_index  = number
  }))
  default = {
    "master1" = { instance_type = "t3.medium",  subnet_index = 0 }
    "worker1" = { instance_type = "t3.small",  subnet_index = 0 }
    # "worker2" = { instance_type = "t3.small",  subnet_index = 0 }
    # "bastion"  = { instance_type = "t3.micro", subnet_index = 0 }
  }
}

resource "aws_instance" "app_server" {
  for_each = var.servers

  ami           = data.aws_ami.ubuntu.id
  instance_type = each.value.instance_type

  # vpc_security_group_ids = [var.default_security_group_id]
  vpc_security_group_ids = [aws_security_group.k8s_nodes.id]
  # subnet_id = var.private_subnets[each.value.subnet_index]
  subnet_id = var.public_subnets[each.value.subnet_index]
  # subnet_id              = var.private_subnets[0]
  associate_public_ip_address = true
  key_name = aws_key_pair.main.key_name

  user_data = <<-EOF
            #!/bin/bash
            apt clean all
            apt install -y python3-pip
            EOF

  tags = {
    Name = each.key
  }
}

resource "aws_security_group" "k8s_nodes" {
  name        = "k8s-nodes-sg"
  description = "Security group for kubernetes nodes"
  vpc_id      = var.vpc_id

  tags = {
    Name = "k8s-nodes-sg"
  }
}

resource "aws_security_group_rule" "ssh" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"

  # cidr_blocks = ["5.152.8.46/32"]
  cidr_blocks = ["0.0.0.0/0"]

  security_group_id = aws_security_group.k8s_nodes.id
}

resource "aws_security_group_rule" "nodes_internal" {
  type                     = "ingress"
  from_port                = 0
  to_port                  = 0
  protocol                 = "-1"

  source_security_group_id = aws_security_group.k8s_nodes.id

  security_group_id = aws_security_group.k8s_nodes.id
}

resource "aws_security_group_rule" "egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.k8s_nodes.id
}

resource "aws_security_group_rule" "alb_to_nodeport" {
  type                     = "ingress"
  from_port                = 30080
  to_port                  = 30080
  protocol                 = "tcp"
  security_group_id        = aws_security_group.k8s_nodes.id
  source_security_group_id = var.alb_security_group_id
}

resource "aws_key_pair" "main" {
  key_name   = "k8s-key"
  public_key = file("C:/Users/ThinkPad/Downloads/k8s-key.pub")
}

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  owners = ["099720109477"]
}