resource "aws_db_subnet_group" "three_tier_db_subnet" {
  name = "three-tier-db-subnet"

  subnet_ids = [
    aws_subnet.private_1.id,
    aws_subnet.private_2.id
  ]

  tags = {
    Name = "Three-Tier-DB-Subnet"
  }
}

resource "aws_db_instance" "three_tier_mysql" {
  identifier        = "three-tier-mysql"
  engine            = "mysql"
  engine_version    = "8.0"
  instance_class    = "db.t3.micro"
  allocated_storage = 20
  storage_type      = "gp3"

  storage_encrypted = true

  db_name  = "threetierdb"
  username = "admin"
  password = var.db_password

  db_subnet_group_name   = aws_db_subnet_group.three_tier_db_subnet.name
  vpc_security_group_ids = [aws_security_group.db_sg.id]

  multi_az            = false
  publicly_accessible = false
  skip_final_snapshot = true
  deletion_protection = false

  tags = {
    Name = "Three-Tier-MySQL"
  }
}

resource "aws_db_instance" "three_tier_read_replica" {
  identifier          = "three-tier-mysql-replica"
  replicate_source_db = aws_db_instance.three_tier_mysql.arn

  instance_class      = "db.t3.micro"
  publicly_accessible = false
  skip_final_snapshot = true

  vpc_security_group_ids = [
    aws_security_group.db_sg.id
  ]

  db_subnet_group_name = aws_db_subnet_group.three_tier_db_subnet.name

  tags = {
    Name = "Three-Tier-MySQL-Read-Replica"
  }
}