output "vpc_id" {
  value = aws_vpc.this.id
}

output "public_subnet_ids" {
  value = [
  for key, subnet in aws_subnet.this : subnet.id
  if var.subnets[key].tier == "public"
  ]
}

output "private_subnet_ids" {
  value = [
  for key, subnet in aws_subnet.this : subnet.id
  if var.subnets[key].tier == "private"
  ]
}

output "database_subnet_ids" {
  value = [
  for key, subnet in aws_subnet.this: subnet.id
  if var.subnets[key].tier == "database"
  ]
}