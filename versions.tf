terraform {
  required_version = ">= 1.16.0, < 2.0.0"

  required_providers {
    google = {
      version = ">= 8.1.0, < 9.0.0"
      source  = "hashicorp/google"
    }

    time = {
      version = "~> 0.12"
      source  = "hashicorp/time"
    }
  }
}