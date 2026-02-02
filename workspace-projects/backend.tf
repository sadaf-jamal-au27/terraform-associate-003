terraform {
  backend "gcs" {
    bucket  = "tf-state-enterprise01"
    prefix  = "platform"
  }
}
