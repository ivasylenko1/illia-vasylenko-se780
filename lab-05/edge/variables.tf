variable "docker_host" {
  type        = string
  description = "Docker engine to use, set by the pipeline"
}

variable "port" {
  type        = number
  description = "Host port for the front door, set by the pipeline"
}

variable "bind_ip" {
  type        = string
  description = "Host address for the front door, set by the pipeline"
}
