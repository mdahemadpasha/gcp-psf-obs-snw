resource "google_project_service" "apis_service" {
  for_each        = var.apis
  service         = each.value
  deletion_policy = "ABANDON"
}