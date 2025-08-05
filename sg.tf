locals {
  inbound_ports = [22, 21]
  outbount_ports = [443, 8080]
}

resource "aws_security_group" "backend_prod_lb" {
   name = "backend_prod_lb"
   dynamic "ingress" {
        for_each = local.inbound_ports
        content {
            from_port   = ingress.value
            to_port     = ingress.value
            protocol    = "tcp"
            cidr_blocks = [ "0.0.0.0/0" ]
        }
    }

}

resource "aws_security_group" "frontend_prod_lb" {
  name = "frontend_prod_lb"
  dynamic "egress" {
        for_each = local.outbount_ports
        content {
            from_port   = egress.value
            to_port     = egress.value
            protocol    = "tcp"
            cidr_blocks = [ "0.0.0.0/0" ] 
        }
    }
}

resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
}

output "vpc_output" {
  value = aws_vpc.main.cidr_block
}

resource "aws_eip" "prod_eip" {
  domain = "vpc"
}

output "prod_eip" {
  value = aws_eip.prod_eip.public_ip
}

output "frontend" {
  value = aws_security_group.frontend_prod_lb.id
}
output "backend" {
  value = aws_security_group.backend_prod_lb.id
}

resource "aws_security_group" "allow_tls" {
  name        = "allow_tls"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.main.id
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  #cidr_ipv4         = "${data.terraform_remote_state.vpc.outputs.main}/16"
  cidr_ipv4         = "10.0.0.0/16"
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}