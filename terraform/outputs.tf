output "server_public_ips" {
  value = aws_instance.web[*].public_ip
}

output "website_url" {
  value = "http://${aws_lb.web.dns_name}"
}

output "vpc_id" {
  value = aws_vpc.main.id
}

output "subnet_ids" {
  value = aws_subnet.public[*].id
}

