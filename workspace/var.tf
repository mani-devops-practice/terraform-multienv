variable "project" {
    default = "roboshop"
  
}


variable "aws_instances" {
    type = map(string)
    default = {
      "dev" = "t3.micro"
      "prod" = "t3.small"
    }
  
}