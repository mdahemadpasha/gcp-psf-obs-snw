data "google_project" "this" {
  project_id = var.project_id
}

resource "google_project_iam_member" "observability_agent_bigquery" {
  project = var.project_id
  role    = "roles/bigquery.admin"
  member  = "serviceAccount:service-${data.google_project.this.number}@gcp-sa-observability.iam.gserviceaccount.com"
}

resource "time_sleep" "wait_for_iam" {
  create_duration = "90s"
  depends_on      = [google_project_iam_member.observability_agent_bigquery]
}

resource "google_observability_link" "trace_spans" {
  project  = var.project_id
  location = google_observability_bucket.trace.location
  bucket   = google_observability_bucket.trace.bucket_id
  dataset  = "Spans"
  link_id  = "tf_lab1_trace"

  depends_on = [time_sleep.wait_for_iam]
}