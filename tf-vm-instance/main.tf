# This code handles automatic API enablement
resource "google_project_service" "osconfig_api" {
  project            = var.project_id
  service            = "osconfig.googleapis.com"
  disable_on_destroy = false
}

locals {
  business_scenarios = [
    {
      environment = "dev"
      team        = "data-science"
      application = "ml-recommendation-engine"
    },
    {
      environment = "prod"
      team        = "backend"
      application = "customer-portal"
    },
    {
      environment = "staging"
      team        = "frontend"
      application = "inventory-api"
    },
    {
      environment = "sandbox"
      team        = "marketing"
      application = "customer-portal"
    }
  ]
}

resource "google_compute_instance" "dummy-finops-vm" {
  count = var.instance_count

  name         = "dummy-finops-vm-${count.index}"
  machine_type = var.machine_type
  zone         = var.zone

  can_ip_forward      = false
  deletion_protection = false
  enable_display      = false

  boot_disk {
    auto_delete = true
    device_name = "dummy-finops-vm-${count.index}"

    initialize_params {
      image = var.boot_image
      size  = 10
      type  = "pd-balanced"
    }

    mode = "READ_WRITE"
  }

  labels = {
    environment           = element(local.business_scenarios, count.index).environment
    team                  = element(local.business_scenarios, count.index).team
    application           = element(local.business_scenarios, count.index).application
    goog-ec-src           = "vm_add-tf"
    goog-ops-agent-policy = "v2-template-1-7-0"
  }

  metadata = {
    enable-osconfig = "TRUE"
  }

  network_interface {
    subnetwork = var.subnetwork

    access_config {
      network_tier = "PREMIUM"
    }

    queue_count = 0
    stack_type  = "IPV4_ONLY"
  }

  reservation_affinity {
    type = "NO_RESERVATION"
  }

  scheduling {
    automatic_restart   = false
    on_host_maintenance = "MIGRATE"
    preemptible         = false
    provisioning_model  = "STANDARD"
  }

  service_account {
    email  = var.service_account_email
    scopes = [
      "https://www.googleapis.com/auth/devstorage.read_only", 
      "https://www.googleapis.com/auth/logging.write", 
      "https://www.googleapis.com/auth/monitoring.write", 
      "https://www.googleapis.com/auth/service.management.readonly", 
      "https://www.googleapis.com/auth/servicecontrol", 
      "https://www.googleapis.com/auth/trace.append"
    ]
  }

  shielded_instance_config {
    enable_integrity_monitoring = true
    enable_secure_boot          = false
    enable_vtpm                 = true
  }
}

module "ops_agent_policy" {
  source        = "github.com/terraform-google-modules/terraform-google-cloud-operations/modules/ops-agent-policy"
  project       = var.project_id
  zone          = var.zone
  assignment_id = "goog-ops-agent-v2-template-1-7-0-${var.zone}"
  
  agents_rule = {
    package_state = "installed"
    version       = "latest"
  }
  
  instance_filter = {
    all = false
    inclusion_labels = [{
      labels = {
        goog-ops-agent-policy = "v2-template-1-7-0"
      }
    }]
  }

  # This forces Terraform to finish enabling the API before executing this module
  depends_on = [
    google_project_service.osconfig_api
  ]
}