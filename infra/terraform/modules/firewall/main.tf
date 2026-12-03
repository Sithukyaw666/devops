resource "google_compute_firewall" "allow_lb" {
  name      = var.name
  network   = var.network
  direction = "INGRESS"

  source_ranges = [
    var.proxy_only_cidr,
    "35.191.0.0/16"
  ]

  allow {
    protocol = "tcp"
    ports    = ["8080"]
  }

  target_service_accounts = [var.node_service_account]
}
