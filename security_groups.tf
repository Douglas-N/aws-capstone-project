
variable "allowed_http_cidr" {
  description = "Trusted IPv4 address in CIDR notation (/32)"
  type        = string

  validation {
    condition = (
      can(cidrnetmask(var.allowed_http_cidr)) &&
      endswith(var.allowed_http_cidr, "/32")
    )
    error_message = "Provide a valid IPv4 address with a /32 prefix."
  }
}

resource "aws_security_group" "wordpress_sg" {
  name        = "wordpress-sg"
  description = "Restricted HTTP access for demonstration"
  vpc_id      = aws_vpc.wordpress_vpc.id

  ingress {
    description = "HTTP from authorised address"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.allowed_http_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "wordpress-sg"
  }
}
