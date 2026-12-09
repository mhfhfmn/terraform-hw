output "subnet_id" {
  value = yandex_vpc_subnet.develop.id
}

output "security_group_id" {
  value = yandex_vpc_security_group.example.id
}