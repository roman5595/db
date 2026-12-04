  enabled_cloudwatch_logs_exports     = var.env == "prod" ? ["audit"] : []

module "compulink_db_audit_log_group" {
  count             = var.env == "prod" ? 1 : 0
  source            = "git@git.abbverify.com:infrastructure/terraform_modules/other.git//log_group"
  name              = "/aws/rds/cluster/${module.compulink_db[0].rds_cluster_identifier}/audit"
  retention_in_days = 1
}
