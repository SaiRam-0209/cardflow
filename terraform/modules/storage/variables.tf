variable "project_id" { type = string }
variable "region" { type = string }
variable "labels" { type = map(string) }
variable "bronze_retention_days" {
  type    = number
  default = 60
}
variable "force_destroy" {
  type        = bool
  default     = true
  description = "Learning project: allow terraform destroy to remove a non-empty bucket"
}
