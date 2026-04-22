resource "aws_db_subnet_group" "main" {
  name       = "${var.env}-db-subnet-group"
  subnet_ids = var.subnet_ids
  tags       = { Name = "${var.env}-db-subnet-group" }
}

resource "aws_db_instance" "main" {
  identifier           = "${var.env}-db"
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"
  allocated_storage    = 20
  db_name              = "appdb"
  username             = "admin"
  password             = var.db_password
  db_subnet_group_name = aws_db_subnet_group.main.name
  vpc_security_group_ids = [var.sg_id]
  skip_final_snapshot  = true
  tags                 = { Name = "${var.env}-rds" }
}

variable "subnet_ids"  { type = list(string) }
variable "sg_id"       {}
variable "db_password" { sensitive = true }
variable "env"         {}

output "endpoint" { value = aws_db_instance.main.endpoint }
