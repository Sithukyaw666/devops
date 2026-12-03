variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "asia-southeast1"
}

variable "cluster_name" {
  description = "GKE cluster name"
  type        = string
  default     = "hello-api-cluster"
}

variable "subnet_cidr" {
  description = "Primary CIDR block for the gke nodes subnet"
  type        = string
  default     = "10.0.0.0/24"
}

variable "proxy_only_cidr" {
  description = "CIDR for regional managed proxy used in gateway"
  type        = string
  default     = "10.0.20.0/24"
}


variable "pod_cidr" {
  description = "Secondary CIDR block for Pods"
  type        = string
  default     = "10.10.0.0/16"
}

variable "svc_cidr" {
  description = "Secondary CIDR for Services"
  type        = string
  default     = "10.0.10.0/24"
}

variable "enable_cloud_nat" {
  description = "Provision Cloud Router & Cloud NAT (set false when testing against floci-gcp emulator)"
  type        = bool
  default     = true
}

variable "master_cidr" {
  description = "CIDR for the GKE control_plane (/28)"
  type        = string
  default     = "172.16.0.0/28"
}

variable "authorized_networks" {
  description = "CIDR allowed to each the GKE API server"
  type = list(object({
    cidr_block   = string
    display_name = string
  }))

  default = [{
    cidr_block   = "0.0.0.0/0"
    display_name = "all"
  }]

}

variable "node_pools" {
  description = "List of node pool configs"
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
  default = [{
    name         = "default-pool"
    machine_type = "e2-standard-2"
    min_count    = 1
    max_count    = 5
    disk_size_gb = 50
    disk_type    = "pd-standard"
    preemptible  = false
    spot         = false
  }]
}
