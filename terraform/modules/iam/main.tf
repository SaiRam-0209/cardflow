# Runtime identity for every pipeline job (Dataproc, Dataflow, Airflow).
resource "google_service_account" "pipeline" {
  account_id   = "cardflow-pipeline"
  display_name = "CardFlow pipeline jobs"
}

# Least privilege: only what the jobs need.
resource "google_project_iam_member" "pipeline" {
  for_each = toset([
    "roles/storage.objectAdmin",
    "roles/bigquery.dataEditor",
    "roles/bigquery.jobUser",
    "roles/dataproc.worker",
    "roles/dataflow.worker",
    "roles/pubsub.editor",
    "roles/secretmanager.secretAccessor",
    "roles/logging.logWriter",
    "roles/monitoring.metricWriter",
  ])
  project = var.project_id
  role    = each.value
  member  = "serviceAccount:${google_service_account.pipeline.email}"
}
