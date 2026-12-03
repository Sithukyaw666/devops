variable "project_id" { type = string }
variable "region" { type = string }
variable "cluster_name" { type = string }
variable "network" { type = string }
variable "subnetwork" { type = string }
variable "pod_range_name" { type = string }
variable "svc_range_name" { type = string }
variable "node_service_account" { type = string }
variable "master_cidr" { type = string }

variable "authorized_networks" {
  type = list(object({
    cidr_block   = string
    display_name = string
  }))
}

variable "node_pools" {
  type = list(object({
    name         = string
    machine_type = string
    min_count    = number
    max_count    = number
    disk_size_gb = number
    disk_type    = string
    preemptible  = bool
    spot         = bool
  }))
}
