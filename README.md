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

