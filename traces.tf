# Default location for NEW observability buckets in this project
resource "google_observability_project_settings" "default" {
  project                  = var.project_id
  location                 = "global"      # settings resource itself lives in "global"
  default_storage_location = "us-central1" # where new observability buckets are created

  depends_on = [google_project_service.apis_service]
}

import {
  to = google_observability_bucket.trace
  id = "projects/${var.project_id}/locations/us/buckets/_Trace"
}

# The Cloud Trace storage bucket, created explicitly so WE choose its location
resource "google_observability_bucket" "trace" {
  project      = var.project_id
  location     = "us"
  bucket_id    = "_Trace" # must be exactly _Trace
  display_name = "Trace bucket for Observability API"
  description  = "Cloud Trace spans for the Terraform training project"
}

# Which projects' traces Trace Explorer queries together
resource "google_observability_trace_scope" "sandbox_test" {
  project        = var.project_id
  location       = "global"
  trace_scope_id = "tf-lab1-scope"
  description    = "Trace scope managed by Terraform Lab 1"
  resource_names = ["projects/${var.project_id}"]

  depends_on = [google_project_service.apis_service]
}