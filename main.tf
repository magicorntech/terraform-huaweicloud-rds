resource "huaweicloud_rds_instance" "main" {
  name              = "${var.tenant}-${var.name}-rds-${var.db_name}-${var.environment}"
  availability_zone = var.ha_mode == "single" ? ["${var.region}${var.az}"] : ["${var.region}${var.az}"]

  # Network settings
  vpc_id            = var.vpc_id
  subnet_id         = var.subnet_id
  security_group_id = huaweicloud_networking_secgroup.main.id

  # Instance settings
  flavor                 = var.db_flavor
  ha_replication_mode    = var.ha_mode == "ha" ? "async" : null
  lower_case_table_names = (var.db_type == "PostgreSQL") ? null : var.lower_case_table_names

  db {
    type     = var.db_type
    version  = var.db_version
    password = random_password.db_password.result
    port     = local.db_port
  }

  # Storage settings
  volume {
    type               = var.volume_type
    size               = var.allocated_storage
    limit_size         = var.max_allocated_storage
    trigger_threshold  = var.trigger_threshold
    disk_encryption_id = var.encryption == true ? var.kms_key_id : null
  }

  # Backup settings
  backup_strategy {
    start_time = var.backup_strategy.start_time
    keep_days  = var.backup_strategy.keep_days
  }

  # Maintenance window
  maintain_begin = var.maintain_begin
  maintain_end   = var.maintain_end

  # SSL settings (MySQL only)
  ssl_enable = var.db_type == "MySQL" ? var.encryption : null

  # Parameters
  dynamic "parameters" {
    for_each = var.parameters
    content {
      name  = keys(parameters.value)[0]
      value = values(parameters.value)[0]
    }
  }

  tags = local.all_tags
}
