variable "region" { type = string }
variable "labels" { type = map(string) }
variable "datasets" {
  type = map(string)
  default = {
    bronze  = "Raw data loaded as-is from files, CDC and streams"
    silver  = "Cleaned, deduplicated, conformed data"
    gold    = "Star schema and aggregates for dashboards"
    ops     = "Pipeline metadata: run logs and data quality results"
    sandbox = "Ad-hoc experiments and test queries"
  }
}
