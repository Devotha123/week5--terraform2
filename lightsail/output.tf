
output "my_public_ip" {
  value = aws_lightsail_instance.server.public_ip_address
}

output "my_user_name" {
  value = aws_lightsail_instance.server.username
}

output "key" {
  value = aws_lightsail_instance.server.key_pair_name
}

output "my_vpc_id" {
  value = aws_vpc.my_vpc.id
}
output "public1_id" {
  value = aws_subnet.public1.id
}

output "public2_id" {
  value = aws_subnet.public2.id
}

output "private1" {
  value = aws_subnet.private1.id
}
output "private2" {
  value = aws_subnet.private2.id
}