locals {
  labels = { project = "cardflow", env = "dev", managed_by = "terraform" }
}

module "storage" {
  source     = "../../modules/storage"
  project_id = var.project_id
  region     = var.region
  labels     = local.labels
}

module "bigquery" {
  source = "../../modules/bigquery"
  region = var.region
  labels = local.labels
}

module "iam" {
  source     = "../../modules/iam"
  project_id = var.project_id
}

module "github_wif" {
  source      = "../../modules/github_wif"
  project_id  = var.project_id
  github_repo = var.github_repo
}

module "cloudsql" {
  source  = "../../modules/cloudsql"
  region  = var.region
  labels  = local.labels
  running = var.oltp_running
}