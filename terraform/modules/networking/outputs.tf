output "subnet" {
  value = aws_subnet.wg
}

output "sg_ssh" {
  value = aws_security_group.ssh
}

output "sg_wireguard" {
  value = aws_security_group.wireguard
}

output "sg_egress" {
  value = aws_security_group.egress
}
