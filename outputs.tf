output "instance_id" {
  description = "ID of the created RDS instance"
  value       = huaweicloud_rds_instance.main.id
}

output "instance_name" {
  description = "Name of the created RDS instance"
  value       = huaweicloud_rds_instance.main.name
}

output "private_ip" {
  description = "Private IP address of the RDS instance"
  value       = huaweicloud_rds_instance.main.private_ips[0]
}

output "port" {
  description = "Port of the RDS instance"
  value       = local.db_port
}

output "status" {
  description = "Status of the RDS instance"
  value       = huaweicloud_rds_instance.main.status
}

output "db_password" {
  description = "Database administrator password"
  value       = random_password.db_password.result
  sensitive   = true
}

output "connection_string" {
  description = "Connection string for the database"
  value       = "${var.db_type == "PostgreSQL" ? "postgresql" : "mysql"}://root:${random_password.db_password.result}@${huaweicloud_rds_instance.main.private_ips[0]}:${local.db_port}/"
  sensitive   = true
}