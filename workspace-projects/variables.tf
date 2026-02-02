variable "project_id" {
    type = string
}

variable "region" {
  description = "The region to deploy resources"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "The zone to deploy the compute instance"
  type        = string
  default     = "us-central1-a"
}