# terraform-huaweicloud-rds

Magicorn made Terraform Module for Huawei Cloud Provider
--
```
module "rds" {
  source         = "magicorntech/rds/huaweicloud"
  version        = "0.0.1"
  tenant         = var.tenant
  name           = var.name
  environment    = var.environment
  region         = var.region
  vpc_id         = module.vpc.vpc_id
  cidr_block     = module.vpc.cidr_block
  subnet_id      = module.vpc.db_subnet_ids[0]
  kms_key_id     = module.dew.rds_key_id[0]
  encryption     = true
  additional_ips = ["10.110.0.112/32", "10.40.0.0/16"]

  # RDS Configuration
  db_name                = "master"
  db_type                = "PostgreSQL"
  db_version             = "16"
  db_flavor              = "rds.pg.n1.large.2"
  az                     = "a"
  ha_mode                = "single"
  maintain_begin         = "02:00"
  maintain_end           = "03:00"
  lower_case_table_names = null # null for PostgreSQL
  parameters             = []

  # Stroage Configuration
  volume_type           = "CLOUDSSD"
  allocated_storage     = 60
  max_allocated_storage = 1000
  trigger_threshold     = 10

  # Backup Policy
  backup_strategy = {
    start_time = "01:00-02:00"
    keep_days  = 7
  }
}
```