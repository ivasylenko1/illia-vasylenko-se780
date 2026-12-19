variable "env" {
  type        = string
  description = "Name of the environment"
}

variable "image" {
  type        = string
  description = "App image with its digest"

  validation {
    condition     = can(regex("@sha256:[0-9a-f]{64}$", var.image))
    error_message = "The image must be given by digest, not by tag."
  }
}

variable "db_password" {
  type        = string
  description = "Password of the database"
  sensitive   = true
}

variable "app_secret" {
  type        = string
  description = "Secret of the app"
  sensitive   = true
}

variable "cat_greeting" {
  type        = string
  description = "Greeting shown by the shop"
}
