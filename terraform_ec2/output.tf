output "public_ip" { 
value = aws_instance.insti.public_ip
}
output "instance_id" {
value = aws_instance.insti.id
}
