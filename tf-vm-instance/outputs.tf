output "vm_names" {
  value       = google_compute_instance.dummy-finops-vm[*].name
  description = "The names of the dummy FinOps virtual machines."
}

output "vm_public_ips" {
  value       = google_compute_instance.dummy-finops-vm[*].network_interface[0].access_config[0].nat_ip
  description = "The public IP addresses assigned to the dummy VMs."
}

output "vm_labels" {
  value       = google_compute_instance.dummy-finops-vm[*].labels
  description = "The labels assigned to the dummy VMs."
}

output "ops_agent_policy_id" {
  value       = module.ops_agent_policy.ops_agent_policy
  description = "The assignment ID of the deployed Ops Agent policy."
}