output "vpc_id" {
  description = "Created VPC ID"
  value       = aws_vpc.main.id
}

output "web_alb_dns" {
  description = "Application Load Balancer DNS"
  value       = aws_lb.web_alb.dns_name
}

output "rds_endpoint" {
  description = "Primary RDS endpoint"
  value       = aws_db_instance.three_tier_mysql.endpoint
}

output "rds_read_replica_endpoint" {
  description = "RDS Read Replica endpoint"
  value       = aws_db_instance.three_tier_read_replica.endpoint
}