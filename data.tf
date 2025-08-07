resource "random_password" "db_password" {
  length           = 16
  special          = true
  min_upper        = 2
  min_lower        = 2
  min_numeric      = 2
  min_special      = 2
  override_special = "!#-_=+"
}

locals {
  default_port = {
    "PostgreSQL" = 5432
    "MySQL"      = 3306
  }

  db_port = local.default_port[var.db_type]

  default_tags = {
    Name        = "${var.tenant}-${var.name}-rds-${var.db_name}-${var.environment}"
    Tenant      = var.tenant
    Project     = var.name
    Environment = var.environment
    Maintainer  = "Magicorn"
    Terraform   = "yes"
  }

  all_tags = merge(local.default_tags)
}
