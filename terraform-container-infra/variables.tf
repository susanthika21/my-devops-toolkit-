variable "container_name" {
  description = "Name of the web application container"
  type        = string
  default     = "my-first-webapp"
}

variable "external_port" {
  description = "Local port to expose the web app on"
  type        = number
  default     = 8080
}
