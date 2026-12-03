locals {
  node_sa_name = "${var.cluster_name}-node-sa"
}

resource "google_service_account" "node-sa" {
  account_id   = local.node_sa_name
  display_name = "GKE Node Service Account (${var.cluster_name})"
  project      = var.project_id
}

locals {
  node_roles = [
    "roles/logging.logWriter",
    "roles/monitoring.metricWriter",
    "roles/monitoring.viewer",
    "roles/stackdriver.resourceMetadata.writer",
    "roles/artifactregistry.reader"
  ]
}

resource "google_project_iam_member" "node_roles" {
  for_each = toset(local.node_roles)
  project  = var.project_id
  role     = each.value
  member   = "serviceAccount:${google_service_account.node-sa.email}"
}
