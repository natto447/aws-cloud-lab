data "aws_ami" "amazon_linux" {

  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_instance" "web" {

  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t3.micro"

  subnet_id = var.public_subnet_id

  vpc_security_group_ids = [
    var.web_sg_id
  ]

  iam_instance_profile = var.instance_profile_name

  key_name = var.key_name

  user_data = file("${path.module}/userdata.sh")

  tags = {
    Name = "laboratorio-web-server"
  }
}