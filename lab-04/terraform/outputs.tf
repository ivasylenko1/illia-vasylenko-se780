output "url" {
  description = "Where the stack answers"
  value       = var.public_url != "" ? trimsuffix(var.public_url, "/") : "http://${var.bind_ip}:${var.port}"
}
