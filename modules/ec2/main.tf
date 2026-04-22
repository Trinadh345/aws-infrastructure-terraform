resource "aws_instance" "app" {
  ami                    = "ami-0f5ee92e2d63afc18"  # Amazon Linux 2 ap-south-1
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.sg_id]
  key_name               = "${var.env}-key"

  tags = { Name = "${var.env}-app-server" }

  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install -y docker
    systemctl start docker
    systemctl enable docker
    usermod -aG docker ec2-user
  EOF
}

variable "subnet_id"     {}
variable "sg_id"         {}
variable "instance_type" { default = "t2.micro" }
variable "env"           {}

output "public_ip"  { value = aws_instance.app.public_ip }
output "private_ip" { value = aws_instance.app.private_ip }
