# Cloud Secret Manager secrets for RDS database connection parameters

resource "huaweicloud_csms_secret" "main_db_host" {
  name        = "${var.tenant}-${var.name}-${var.environment}-rds-${var.db_name}-host"
  description = "Database host endpoint - Managed by Magicorn"
  secret_text = huaweicloud_rds_instance.main.private_ips[0]
  
  tags = local.all_tags
}

resource "huaweicloud_csms_secret" "main_db_port" {
  name        = "${var.tenant}-${var.name}-${var.environment}-rds-${var.db_name}-port"
  description = "Database port - Managed by Magicorn"
  secret_text = tostring(local.db_port)
  
  tags = local.all_tags
}

resource "huaweicloud_csms_secret" "main_db_name" {
  name        = "${var.tenant}-${var.name}-${var.environment}-rds-${var.db_name}-name"
  description = "Database name - Managed by Magicorn"
  secret_text = var.db_name
  
  tags = local.all_tags
}

resource "huaweicloud_csms_secret" "main_db_user" {
  name        = "${var.tenant}-${var.name}-${var.environment}-rds-${var.db_name}-user"
  description = "Database username - Managed by Magicorn"
  secret_text = "root"
  
  tags = local.all_tags
}

resource "huaweicloud_csms_secret" "main_db_pass" {
  name        = "${var.tenant}-${var.name}-${var.environment}-rds-${var.db_name}-pass"
  description = "Database password - Managed by Magicorn"
  secret_text = random_password.db_password.result
  
  tags = local.all_tags
}

resource "huaweicloud_csms_secret" "main_db_connection_string" {
  name        = "${var.tenant}-${var.name}-${var.environment}-rds-${var.db_name}-connection-string"
  description = "Complete database connection string - Managed by Magicorn"
  secret_text = "${var.db_type == "PostgreSQL" ? "postgresql" : "mysql"}://root:${random_password.db_password.result}@${huaweicloud_rds_instance.main.private_ips[0]}:${local.db_port}/"
  
  tags = local.all_tags
} 