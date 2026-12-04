  enabled_cloudwatch_logs_exports     = ["audit"]

module "pattern_db_audit_log_group" {
  count             = var.pattern_rds ? 1 : 0
  source            = "git@git.abbverify.com:infrastructure/terraform_modules/other.git//log_group"
  name              = "/aws/rds/cluster/${module.pattern_db[0].rds_cluster_identifier}/audit"
  retention_in_days = 1
}
