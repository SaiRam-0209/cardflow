output "instance_name" { value = google_sql_database_instance.oltp.name }
output "connection_name" { value = google_sql_database_instance.oltp.connection_name }
output "password_secret" { value = google_secret_manager_secret.app_password.secret_id }