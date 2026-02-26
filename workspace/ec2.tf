resource "aws_instance" "example" {
  ami           = local.id_ami
  instance_type = lookup(var.aws_instances, local.environment)
  vpc_security_group_ids = [aws_security_group.allow_tls.id]

  tags = {
    Name = "terraform-${local.environment}"
    Project = "roboshop"
    Environment = local.environment
  }
}

resource "aws_security_group" "allow_tls" {
  name        = "allow-all-terraform-${local.environment}" # this is for AWS account
  description = "Allow TLS inbound traffic and all outbound traffic"

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "allow-all-terraform-${local.environment}"
  }
}