variable "region" {
  description = "Default region for Observability API Initiative"
  default     = "us-central1"
}

variable "project_id" {
  description = "Sandbox Project ID where we are testing the service enablements"
  default     = "psf-obs-snw-1fc4"
}

variable "log_bucket_id" {
  description = "ID for custom log bucket"
  default     = "log_bucket_id"

}

variable "apis" {

  description = "API required for Observability API for sandbox testing"
  type        = map(string)
  default = {
    Observability = "observability.googleapis.com"
    CloudTrace    = "cloudtrace.googleapis.com"
    BigQuery      = "bigquery.googleapis.com"
  }

}