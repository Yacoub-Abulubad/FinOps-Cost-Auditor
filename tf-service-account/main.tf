module "service_accounts" {
  source = "terraform-google-modules/service-accounts/google"
  version = "~> 4.0"
  
  project_id    = var.project_id
  prefix        = "tf"
  names         = ["bq-deployer"]
  display_name  = "FinOps Service Accounts"
  description   = "Service accounts required to run operations for the FinOps project"

  project_roles = ["${var.project_id}=>roles/bigquery.dataOwner"]
}