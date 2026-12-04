  enabled_cloudwatch_logs_exports     = var.env == "prod" ? ["audit"] : []

module "rds_simoneye_compulink_audit_log_group" {
  source            = "git@git.abbverify.com:infrastructure/terraform_modules/other.git//log_group"
  name              = "/aws/rds/cluster/${module.rds_simoneye_compulink.rds_cluster_identifier}/audit"
  retention_in_days = 1
}
