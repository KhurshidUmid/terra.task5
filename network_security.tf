# ---------------------------------------------
# SSH Security Group
# ---------------------------------------------
resource "aws_security_group" "ssh_sg" {
  name        = "cmtr-xv69vdlr-ssh-sg"
  description = "SSH access security group"
  vpc_id      = var.vpc_id
  tags = {
    Project = "cmtr-xv69vdlr"
  }
}

resource "aws_security_group_rule" "ssh_rule" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  security_group_id = aws_security_group.ssh_sg.id
  cidr_blocks       = var.allowed_ip_range
}

resource "aws_security_group_rule" "ssh_icmp_rule" {
  type              = "ingress"
  from_port         = -1
  to_port           = -1
  protocol          = "icmp"
  security_group_id = aws_security_group.ssh_sg.id
  cidr_blocks       = var.allowed_ip_range
}

# ---------------------------------------------
# Public HTTP Security Group
# ---------------------------------------------
resource "aws_security_group" "public_http_sg" {
  name        = "cmtr-xv69vdlr-public-http-sg"
  description = "Public HTTP access security group"
  vpc_id      = var.vpc_id
  tags = {
    Project = "cmtr-xv69vdlr"
  }
}

resource "aws_security_group_rule" "public_http_rule" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  security_group_id = aws_security_group.public_http_sg.id
  cidr_blocks       = var.allowed_ip_range
}

resource "aws_security_group_rule" "public_icmp_rule" {
  type              = "ingress"
  from_port         = -1
  to_port           = -1
  protocol          = "icmp"
  security_group_id = aws_security_group.public_http_sg.id
  cidr_blocks       = var.allowed_ip_range
}

# ---------------------------------------------
# Private HTTP Security Group
# ---------------------------------------------
resource "aws_security_group" "private_http_sg" {
  name        = "cmtr-xv69vdlr-private-http-sg"
  description = "Private HTTP access security group (from public SG only)"
  vpc_id      = var.vpc_id
  tags = {
    Project = "cmtr-xv69vdlr"
  }
}

resource "aws_security_group_rule" "private_http_rule" {
  type                     = "ingress"
  from_port                = 8080
  to_port                  = 8080
  protocol                 = "tcp"
  security_group_id        = aws_security_group.private_http_sg.id
  source_security_group_id = aws_security_group.public_http_sg.id
}

resource "aws_security_group_rule" "private_icmp_rule" {
  type                     = "ingress"
  from_port                = -1
  to_port                  = -1
  protocol                 = "icmp"
  security_group_id        = aws_security_group.private_http_sg.id
  source_security_group_id = aws_security_group.public_http_sg.id
}

# ---------------------------------------------
# Attach Security Groups to Network Interfaces
# ---------------------------------------------
resource "aws_network_interface_sg_attachment" "public_ssh_attach" {
  security_group_id    = aws_security_group.ssh_sg.id
  network_interface_id = data.aws_instance.public_instance.network_interface_id
}

resource "aws_network_interface_sg_attachment" "public_http_attach" {
  security_group_id    = aws_security_group.public_http_sg.id
  network_interface_id = data.aws_instance.public_instance.network_interface_id
}

resource "aws_network_interface_sg_attachment" "private_ssh_attach" {
  security_group_id    = aws_security_group.ssh_sg.id
  network_interface_id = data.aws_instance.private_instance.network_interface_id
}

resource "aws_network_interface_sg_attachment" "private_http_attach" {
  security_group_id    = aws_security_group.private_http_sg.id
  network_interface_id = data.aws_instance.private_instance.network_interface_id
}
# ---------------------------------------------
# Data sources to get network interface IDs
# ---------------------------------------------
data "aws_instance" "public_instance" {
  instance_id = var.public_instance_id
}

data "aws_instance" "private_instance" {
  instance_id = var.private_instance_id
}
