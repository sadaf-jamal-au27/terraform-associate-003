terraform {
    required_providers {
        google = {
            source  = "hashicorp/google"
            version = "~> 5.0"
        }
    }
}

provider "google" {
    project = var.project_a
    region  = "asia-southeast1"
}

provider "google" {
    alias = "project_b"
    project = var.project_b
    region  = "asia-southeast1"
}