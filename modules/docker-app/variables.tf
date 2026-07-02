variable "docker_container_name" {
  description = "Name of the docker container"
  type        = string
}

variable "nginx_host_port" {
  description = "Host port to map to the Nginx container's port 80"
  type        = number
  validation {
    condition     = var.nginx_host_port >= 1024 && var.nginx_host_port <= 65535
    error_message = "nginx_host_port must be between 1024 and 65535."
  }
}

variable "docker_port" {
  description = "Interntal docker port"
  type        = number
}

variable "docker_network_name" {
  description = "Name of the custom Docker network"
  type        = string
}

variable "docker_volume_name" {
  description = "Name of the Docker volume mounted into Nginx"
  type        = string
}

variable "nginx_image" {
  description = "Nginx image to pull"
  type        = string
}

variable "curl_image" {
  description = "curl image used for the health-check container"
  type        = string
}

variable "container_labels" {
  description = "Common labels applied to all Docker containers"
  type        = map(string)
}

variable "health_checker_container_name" {
  description = "Name of the health checker container"
  type        = string
}

variable "nginx_container_path" {
  description = "Container path where the Docker volume is mounted"
  type        = string
}

variable "healthcheck_interval" {
  description = "Interval between Docker health checks"
  type        = string
}

variable "healthcheck_timeout" {
  description = "Maximum time to wait for a Docker health check"
  type        = string
}

variable "healthcheck_retries" {
  description = "Number of consecutive failed health checks before marking the container as unhealthy"
  type        = number
}

variable "health_check_interval_seconds" {
  description = "Polling interval, in seconds, used by the health checker container"
  type        = number
}