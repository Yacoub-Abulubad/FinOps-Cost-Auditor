# FinOps-Cost-Auditor
This project aims at setting up automated cost tracking, identifying wasted spend and visualizing costs for better readability

## Terraform: Service Account Setup

This repo includes a Terraform configuration in [tf-service-account](tf-service-account) to create a service account and assign BigQuery access.

### Prerequisites

- Terraform installed
- gcloud CLI installed
- Access to GCP project `<project_id>`

### Authenticate (ADC)

Terraform uses Google Application Default Credentials (ADC):

```bash
gcloud auth application-default login
gcloud auth application-default set-quota-project <project_id>
```

Quick health check:

```bash
gcloud auth application-default print-access-token >/dev/null && echo ADC_OK || echo ADC_FAIL
```

### Run Terraform

```bash
cd tf-service-account
terraform init
terraform plan -var='project_id=<project_id>'
terraform apply -var='project_id=<project_id>'
```

## Terraform: BigQuery Setup

This repo includes a Terraform configuration in [tf-big-query](tf-big-query) to create the billing dataset, create the billing table, and grant dataset access to the service account created in [tf-service-account](tf-service-account).

### Inputs

The main inputs in [tf-big-query/variables.tf](/Users/yacoubyousef/Projects/FinOps-Cost-Auditor/tf-big-query/variables.tf) are:

- `project_id`
- `expiration`
- `time_partitioning`
- `dataset_labels`
- `service_account_email`
- `tables`

### Configure Variables

The expected workflow is:

1. Create the service account in [tf-service-account](tf-service-account).
2. Copy the created service account email.
3. Set `service_account_email` in [tf-big-query/Terraform.tfvars](/Users/yacoubyousef/Projects/FinOps-Cost-Auditor/tf-big-query/Terraform.tfvars).

Example:

```hcl
project_id            = "finops-cost-auditor"
expiration            = 5184000000
service_account_email = "tf-bq-deployer@finops-cost-auditor.iam.gserviceaccount.com"
time_partitioning     = "DAY"
```

### Run Terraform

```bash
cd tf-big-query
terraform init
terraform plan -var-file="Terraform.tfvars"
terraform apply -var-file="Terraform.tfvars"
```

### What It Creates

- BigQuery dataset `billing_dataset`
- BigQuery table(s) defined in `tables`
- Dataset IAM binding granting `roles/bigquery.dataEditor` to the configured service account

### Outputs

Useful outputs from [tf-big-query/outputs.tf](/Users/yacoubyousef/Projects/FinOps-Cost-Auditor/tf-big-query/outputs.tf) include:

- `dataset_id`
- `dataset_name`
- `dataset_project`
- `table_id`
- `table_name`
- `dataset_labels`
- `table_labels`
