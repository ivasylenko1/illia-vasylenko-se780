variable "docker_host" {
  type        = string
  description = "Docker engine to use, set by the pipeline"
}

variable "image" {
  type        = string
  description = "App image with its digest, set by the pipeline"
}

variable "db_password" {
  type        = string
  description = "DB_PASSWORD secret of this environment"
  sensitive   = true
}

variable "app_secret" {
  type        = string
  description = "APP_SECRET secret of this environment"
  sensitive   = true
}

variable "cat_greeting" {
  type        = string
  description = "CAT_GREETING variable of this environment"
}
