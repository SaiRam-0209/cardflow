output "lake_bucket" { value = module.storage.bucket_url }
output "datasets" { value = module.bigquery.dataset_ids }
output "pipeline_sa" { value = module.iam.pipeline_sa_email }

# Copy these two into GitHub -> Settings -> Secrets and variables -> Actions -> Variables
output "WIF_PROVIDER" { value = module.github_wif.provider_name }
output "CI_SA_EMAIL" { value = module.github_wif.ci_sa_email }
output "oltp_connection_name" { value = module.cloudsql.connection_name }
output "oltp_password_secret" { value = module.cloudsql.password_secret }