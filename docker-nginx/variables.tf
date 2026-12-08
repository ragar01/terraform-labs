variable "image_name" {
  description = "Docker image to pull and run."
  type        = string
  default     = "nginx:latest"
}

variable "container_name" {
  description = "Name for the running container."
  type        = string
  default     = "terraform-lab-nginx"
}

variable "container_port" {
  description = "Port inside the container that nginx listens on."
  type        = number
  default     = 80
}

variable "host_port" {
  description = "Port on your PC mapped to the container port. Change this to 8081 to practice a declarative change."
  type        = number
  default     = 8080
}
