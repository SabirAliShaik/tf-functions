resource "aws_instance" "Web-App" {
  count                       = var.environment == "prod" ? 3 : 1
  ami                         = lookup(var.amis, var.aws_region)
  instance_type               = "t2.micro"
  subnet_id                   = element(aws_subnet.Public-Subnet[*].id, count.index)
  key_name                    = var.key-name
  vpc_security_group_ids      = [aws_security_group.allow_all.id]
  associate_public_ip_address = true
  tags = {
    Name        = "Web-App-${count.index + 1}"
    Owner       = local.Owner
    Cost_Center = local.cost_center
    Environment = var.environment
  }
}
