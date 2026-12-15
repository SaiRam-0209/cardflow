variable "project_id" { type = string }
variable "region" {
  type    = string
  default = "asia-south1"
}
variable "github_repo" {
  type        = string
  description = "owner/repo for GitHub Actions, e.g. SaiRam-0209/cardflow"
}

variable "oltp_running" {
  type    = bool
  default = true
}