module "vpc" {
  source = "./modules/vpc"

  project_id       = var.project_id
  region           = var.region
  network_name     = "${var.cluster_name}-vpc"
  subnet_name      = "${var.cluster_name}-subnet"
  subnet_cidr      = var.subnet_cidr
  pod_cidr         = var.pod_cidr
  svc_cidr         = var.svc_cidr
  enable_cloud_nat = var.enable_cloud_nat
  proxy_only_cidr  = var.proxy_only_cidr
}

module "iam" {
  source = "./modules/iam"

  project_id   = var.project_id
  cluster_name = var.cluster_name
}

module "firewall" {
  source = "./modules/firewall"

  name                 = "${var.cluster_name}-firewall"
  network              = module.vpc.network_name
  node_service_account = module.iam.node_service_account_email
  proxy_only_cidr      = module.vpc.proxy_only_cidr

  depends_on = [module.vpc, module.iam]
}

module "gke" {
  source = "./modules/gke"

  project_id           = var.project_id
  region               = var.region
  cluster_name         = var.cluster_name
  network              = module.vpc.network_name
  subnetwork           = module.vpc.subnet_name
  pod_range_name       = module.vpc.pod_range_name
  svc_range_name       = module.vpc.svc_range_name
  node_service_account = module.iam.node_service_account_email

  node_pools          = var.node_pools
  master_cidr         = var.master_cidr
  authorized_networks = var.authorized_networks

  depends_on = [module.vpc, module.iam]
}
