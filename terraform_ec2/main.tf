terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  required_version = ">= 1.6.0"
}
provider "aws"{
region = "ap-south-1"
}
resource "aws_security_group" "allow_ssh_http" {
name = "allow_ssh_http"
description = "Allow ssh http "
 
ingress { 
description = "SSH"
from_port = 22
to_port = 22
protocol = "tcp"
cidr_blocks = ["0.0.0.0/0"]
}
ingress {
description = "HTTP"
from_port = 80
to_port = 80 
protocol = "tcp"
cidr_blocks = ["0.0.0.0/0"]
}
ingress {
description = "HTTPS"
from_port = 443
to_port = 443
protocol ="tcp"
cidr_blocks = ["0.0.0.0/0"]
}
egress {
from_port = 0 
to_port = 0
protocol = "-1"
cidr_blocks =["0.0.0.0/0"] 
}
}
resource "aws_instance" "insti" {
ami = var.ami
key_name = var.key 
instance_type = var.instance 
vpc_security_group_ids = [aws_security_group.allow_ssh_http.id]
tags = {
Name ="terra-demo"
}
provisioner "remote-exec" {
inline = [
"sudo apt update -y",
"sudo apt install -y nginx",
"echo '<h1>Hello from terraform EC2 <h1>'| sudo tee /var/www/html/index.html"
]
connection {
type = "ssh"
user = "ubuntu"
private_key = file("${var.key}.pem")
host= self.public_ip
}
}
}

