# Data lake bucket. Prefixes inside it: bronze/, checkpoints/, code/, temp/
resource "google_storage_bucket" "lake" {
  name                        = "${var.project_id}-cardflow-lake"
  location                    = var.region
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  force_destroy               = var.force_destroy

  lifecycle_rule {
    condition {
      age            = var.bronze_retention_days
      matches_prefix = ["bronze/"]
    }
    action { type = "Delete" }
  }

  lifecycle_rule {
    condition {
      age            = 3
      matches_prefix = ["temp/"]
    }
    action { type = "Delete" }
  }

  labels = var.labels
}
