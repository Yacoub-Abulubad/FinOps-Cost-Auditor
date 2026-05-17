resource "google_bigquery_dataset" "main" {
  dataset_id    = var.dataset_id
  friendly_name = var.dataset_name
  description   = var.description
  location      = var.location

  default_table_expiration_ms = var.expiration
  project                     = var.project_id
  labels                      = var.dataset_labels

  lifecycle {
    ignore_changes = [default_partition_expiration_ms]
  }
}

resource "google_bigquery_table" "main" {
  count         = length(var.tables)
  dataset_id    = google_bigquery_dataset.main.dataset_id
  friendly_name = var.tables[count.index]["table_id"]
  table_id      = var.tables[count.index]["table_id"]
  labels        = var.tables[count.index]["labels"]
  schema        = file(var.tables[count.index]["schema"])
  project       = var.project_id

  time_partitioning {
    type = var.time_partitioning
  }
}
