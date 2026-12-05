output "webapp_url" {
  description = "The local URL of the web application"
  value       = "http://localhost:${var.external_port}"
}

output "container_name" {
  description = "The name of the running container"
  value       = docker_container.webapp.name
}

output "container_id" {
  description = "The Docker container ID"
  value       = docker_container.webapp.id
}
