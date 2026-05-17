variable "expiration" {
  description = "TTL of tables using the dataset in MS"
  default     = null
}


variable "project_id" {
  description = "Project where the dataset and table are created"
}

variable "time_partitioning" {
  description = "Configures time-based partitioning for this table"
}

variable "dataset_labels" {
  description = "A mapping of labels to assign to the table"
  type        = map(string)
}

variable "service_account_email" {
  description = "Email of the service account to grant BigQuery access to"
  type        = string
  default     = ""
}

variable "tables" {
  description = "A list of maps that includes both table_id and schema in each element, the table(s) will be created on the single dataset"
  default     = []
  type        = list(object({
    table_id  = string,
    schema    = string,
    labels    = map(string),
}))
}