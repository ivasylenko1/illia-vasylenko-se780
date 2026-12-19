variable "docker_host" {
  type        = string
  description = "Docker engine to use, set by the workflow"
}

variable "port" {
  type        = number
  description = "Host port for the gateway, set by the workflow"
}

variable "bind_ip" {
  type        = string
  description = "Host address for the gateway, set by the workflow"
}

variable "public_url" {
  type        = string
  description = "Public address of the stack, set by the workflow"
  default     = ""
}

variable "name" {
  type        = string
  description = "Prefix for every name in the stack"
  default     = "illia"
}

variable "replicas" {
  type        = number
  description = "Number of web copies"
  default     = 2
}
