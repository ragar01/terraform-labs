output "container_id" {
  description = "ID of the running nginx container."
  value       = docker_container.nginx.id
}

output "container_name" {
  description = "Name of the running nginx container."
  value       = docker_container.nginx.name
}

output "image_id" {
  description = "ID of the nginx image pulled by Terraform."
  value       = docker_image.nginx.image_id
}

output "url" {
  description = "URL where the nginx welcome page should answer."
  value       = "http://localhost:${var.host_port}"
}
