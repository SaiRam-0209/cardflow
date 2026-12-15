terraform {
  required_version = ">= 1.6"
  required_providers {
    random = { source = "hashicorp/random", version = "~> 3.6" }
    google = { source = "hashicorp/google", version = "~> 6.0" }
  }
  # Remote state. Bucket name is passed at init time:
  #   terraform init -backend-config="bucket=<PROJECT_ID>-tfstate"
  backend "gcs" {
    prefix = "cardflow/dev"
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}
