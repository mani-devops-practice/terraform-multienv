locals {
  id_ami = data.aws_ami.example.id
  environment = terraform.workspace
}