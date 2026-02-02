terraform {
  backend "gcs" {
    bucket = "terraform-state-unique-bucket-12345"
    prefix = "terraform/state"
  }
}