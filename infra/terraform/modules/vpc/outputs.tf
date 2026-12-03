output "network_name" {
  value = google_compute_network.this.name
}
output "network_id" {
  value = google_compute_network.this.id
}
output "subnet_name" {
  value = google_compute_subnetwork.this.name
}
output "subnet_id" {
  value = google_compute_subnetwork.this.id
}
output "pod_range_name" {
  value = "pods"
}
output "svc_range_name" {
  value = "services"
}
output "proxy_only_cidr" {
  value = google_compute_subnetwork.proxy_only.ip_cidr_range
}

