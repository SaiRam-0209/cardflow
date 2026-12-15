variable "region" { type = string }
variable "labels" { type = map(string) }
variable "tier" {
  type    = string
  default = "db-f1-micro"
}
variable "running" {
  type        = bool
  default     = true
  description = "false = stop the instance (no compute cost, data kept)"
}