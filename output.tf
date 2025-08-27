output "public-ip-ak" {
  value = aws_instance.server.public_ip
}
output "vpc-id" {
  value = aws_vpc.my-vpc.id
}

