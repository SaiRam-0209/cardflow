# One dataset per medallion layer, so access and retention can differ per layer.
resource "google_bigquery_dataset" "layer" {
  for_each                   = var.datasets
  dataset_id                 = "cardflow_${each.key}"
  location                   = var.region
  description                = each.value
  delete_contents_on_destroy = true
  labels                     = merge(var.labels, { layer = each.key })
}
