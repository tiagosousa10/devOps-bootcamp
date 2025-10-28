resource "aws_instance" "amb-prod" {
  count = 1
  ami           = "ami-09a9858973b288bdd"
  instance_type = "t3.micro"
  key_name = "Terraform"
  vpc_security_group_ids = [aws_security_group.allow_ssh.id,aws_security_group.allow_http.id,aws_security_group.allow_egress.id,]
  user_data = file("script.sh")

  tags = {
    Name = "amb-prod"
  }
}

