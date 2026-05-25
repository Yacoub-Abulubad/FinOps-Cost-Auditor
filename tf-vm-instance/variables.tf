variable "project_id" {
  type        = string
  description = "The GCP Project ID where resources will be deployed."
  default     = "finops-cost-auditor"
}

variable "region" {
  type        = string
  description = "The GCP region for regional resources."
  default     = "us-central1"
}

variable "zone" {
  type        = string
  description = "The GCP zone where the VM instances will reside."
  default     = "us-central1-f"
}

variable "instance_count" {
  type        = number
  description = "The number of dummy VMs to provision."
  default     = 5
}

variable "machine_type" {
  type        = string
  description = "The machine type to use for the VMs."
  default     = "e2-micro"
}

variable "boot_image" {
  type        = string
  description = "The OS image for the boot disk."
  default     = "projects/debian-cloud/global/images/debian-12-bookworm-v20260513"
}

variable "subnetwork" {
  type        = string
  description = "The subnetwork self-link or name to attach the network interface to."
  default     = "projects/finops-cost-auditor/regions/us-central1/subnetworks/default"
}

variable "service_account_email" {
  type        = string
  description = "The service account email attached to the instance."
  default     = "311968652752-compute@developer.gserviceaccount.com"
}