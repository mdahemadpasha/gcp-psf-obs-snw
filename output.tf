output "trace_bucket" {
  value = google_observability_bucket.trace.id
}

output "trace_scope" {
  value = google_observability_trace_scope.sandbox_test.id
}
