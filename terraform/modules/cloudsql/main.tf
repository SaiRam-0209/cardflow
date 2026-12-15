# App user's password: generated, never typed, stored in Secret Manager
resource "random_password" "app" {
  length  = 24
  special = false
}

resource "google_sql_database_instance" "oltp" {
  name                = "cardflow-oltp"
  database_version    = "POSTGRES_16"
  region              = var.region
  deletion_protection = false # learning project; true in real life

  settings {
    tier              = var.tier
    edition           = "ENTERPRISE"
    availability_type = "ZONAL"
    disk_size         = 10
    activation_policy = var.running ? "ALWAYS" : "NEVER" # NEVER = stopped, data kept
    user_labels       = var.labels

    ip_configuration {
      ipv4_enabled = true
    }

    # Required for log-based CDC (Datastream reads the WAL)
    database_flags {
      name  = "cloudsql.logical_decoding"
      value = "on"
    }
  }
}

resource "google_sql_database" "cardflow" {
  name     = "cardflow"
  instance = google_sql_database_instance.oltp.name
}

resource "google_sql_user" "app" {
  name     = "cardflow_app"
  instance = google_sql_database_instance.oltp.name
  password = random_password.app.result
}

resource "google_secret_manager_secret" "app_password" {
  secret_id = "cardflow-oltp-app-password"
  labels    = var.labels
  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "app_password" {
  secret      = google_secret_manager_secret.app_password.id
  secret_data = random_password.app.result
}