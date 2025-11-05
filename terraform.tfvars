aws_region         = "us-east-1"
vpc_cidr           = "10.0.0.0/16"
azs                = ["us-east-1a", "us-east-1b", "us-east-1c"]
public_subnet_cidr = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
vpc_name           = "tf-functions-demo"
Main_Routing_Table = "Terraform_Main_table-testing"
environment        = "prod"
key-name           = "aws-login"
inbound_rules      = [80, 443, 22, 8080, 3306, 8443]
amis = {
  us-east-1 = "ami-0360c520857e3138f",
  us-east-2 = "ami-0b2f6494ff0b07a0e",
}
