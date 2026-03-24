terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "4.51.0"
    }
  }
}

provider "google" {
  project = var.gcp_project_id
  region  = var.gcp_region
}

resource "google_project" "project" {
  project_id = var.gcp_project_id
  name       = var.gcp_project_id
  org_id     = var.gcp_org_id
}
