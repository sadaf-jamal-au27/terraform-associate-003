terraform {
  backend "gcs" {
    bucket = "sadaf-state-bucket"
    prefix = "platform"
  }
}