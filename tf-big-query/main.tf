module "bigquery_billing" {
  source = "./modules/local-bigquery"
  dataset_id = "billing_dataset"
  dataset_name = "Billing Dataset"
  description = "This BQ dataset will be used to collect the billings of different resources, teams and environments"
  project_id = var.project_id
  location = "EU"
  expiration = var.expiration
  tables = var.tables
  time_partitioning = var.time_partitioning
  dataset_labels = var.dataset_labels
}

# Grant service account access to the BigQuery dataset
resource "google_bigquery_dataset_iam_member" "service_account_editor" {
  count      = var.service_account_email != "" ? 1 : 0
  dataset_id = "billing_dataset"
  role       = "roles/bigquery.dataEditor"
  member     = "serviceAccount:${var.service_account_email}"
  project    = var.project_id
  depends_on = [module.bigquery_billing]
}
