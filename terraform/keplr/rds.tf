  enabled_cloudwatch_logs_exports     = var.env == "prod" ? ["audit"] : []

module "rds_keplr_alogic_audit_log_group" {
  count             = var.env == "prod" ? 1 : 0
  source            = "git@git.abbverify.com:infrastructure/terraform_modules/other.git//log_group"
  name              = "/aws/rds/cluster/${module.rds_keplr_alogic[0].rds_cluster_identifier}/audit"
  retention_in_days = 1
}


  enabled_cloudwatch_logs_exports     = var.env == "prod" ? ["audit"] : []

module "rds_keplr_compulink_audit_log_group" {
  count             = var.env == "prod" ? 1 : 0
  source            = "git@git.abbverify.com:infrastructure/terraform_modules/other.git//log_group"
  name              = "/aws/rds/cluster/${module.rds_keplr_compulink[0].rds_cluster_identifier}/audit"
  retention_in_days = 1
}


  enabled_cloudwatch_logs_exports     = var.env == "prod" ? ["audit"] : []

module "rds_keplr_crystalpm_audit_log_group" {
  count             = var.env == "prod" ? 1 : 0
  source            = "git@git.abbverify.com:infrastructure/terraform_modules/other.git//log_group"
  name              = "/aws/rds/cluster/${module.rds_keplr_crystalpm[0].rds_cluster_identifier}/audit"
  retention_in_days = 1
}


  enabled_cloudwatch_logs_exports     = var.env == "prod" ? ["audit"] : []

module "rds_keplr_rev360_audit_log_group" {
  count             = var.env == "prod" ? 1 : 0
  source            = "git@git.abbverify.com:infrastructure/terraform_modules/other.git//log_group"
  name              = "/aws/rds/cluster/${module.rds_keplr_rev360[0].rds_cluster_identifier}/audit"
  retention_in_days = 1
}


  enabled_cloudwatch_logs_exports     = var.env == "prod" ? ["audit"] : []

module "rds_keplr_mve_audit_log_group" {
  count             = var.env == "prod" ? 1 : 0
  source            = "git@git.abbverify.com:infrastructure/terraform_modules/other.git//log_group"
  name              = "/aws/rds/cluster/${module.rds_keplr_mve[0].rds_cluster_identifier}/audit"
  retention_in_days = 1
}


  enabled_cloudwatch_logs_exports     = var.env == "prod" ? ["audit"] : []

module "rds_keplr_eligibility_audit_log_group" {
  count             = var.env == "prod" ? 1 : 0
  source            = "git@git.abbverify.com:infrastructure/terraform_modules/other.git//log_group"
  name              = "/aws/rds/cluster/${module.rds_keplr_eligibility[0].rds_cluster_identifier}/audit"
  retention_in_days = 1
}


  enabled_cloudwatch_logs_exports     = var.env == "prod" ? ["audit"] : []

module "rds_keplr_enc_audit_log_group" {
  count             = var.env == "prod" ? 1 : 0
  source            = "git@git.abbverify.com:infrastructure/terraform_modules/other.git//log_group"
  name              = "/aws/rds/cluster/${module.rds_keplr_enc[0].rds_cluster_identifier}/audit"
  retention_in_days = 1
}


  enabled_cloudwatch_logs_exports     = var.env == "prod" ? ["audit"] : []

module "rds_office_mate_audit_log_group" {
  count             = var.env == "prod" ? 1 : 0
  source            = "git@git.abbverify.com:infrastructure/terraform_modules/other.git//log_group"
  name              = "/aws/rds/cluster/${module.rds_office_mate[0].rds_cluster_identifier}/audit"
  retention_in_days = 1
}
