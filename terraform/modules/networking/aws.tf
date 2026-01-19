resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  enable_dns_support = true
  enable_dns_hostnames = true
  tags = { Name = "vpc.${var.domain}" }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id
  tags = { Name = "igw.${var.domain}" }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
}

resource "aws_subnet" "wg" {
  vpc_id = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"
  map_public_ip_on_launch = true
  availability_zone = "us-east-1a"
  tags = { Name = "subnet.${var.domain}" }
}

resource "aws_route_table_association" "wg_public" {
  subnet_id = aws_subnet.wg.id
  route_table_id = aws_route_table.public.id
}

resource "aws_security_group" "ssh" {
  name = "sg.ssh.${var.domain}"
  vpc_id = aws_vpc.main.id
  description = "Allow SSH"

  ingress {
    description = "SSH TCP"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH UDP"
    from_port = 22
    to_port = 22
    protocol = "udp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "sg.ssh.${var.domain}"
  }
}

resource "aws_security_group" "wireguard" {
  name = "sg.wireguard.${var.domain}"
  vpc_id = aws_vpc.main.id
  description = "Allow WIREGUARD"

  ingress {
    description = "WIREGUARD TCP"
    from_port = 51820
    to_port = 51820
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "WIREGUARD UDP"
    from_port = 51820
    to_port = 51820
    protocol = "udp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "sg.wireguard.${var.domain}"
  }
}

resource "aws_security_group" "egress" {
  name = "sg.egress.${var.domain}"
  vpc_id = aws_vpc.main.id
  description = "Allow internet access"

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "sg.egress.${var.domain}"
  }
}
