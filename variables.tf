variable "gitea_base_url" {
  description = "Base URL of the Gitea instance"
  type        = string
}

variable "gitea_token" {
  description = "Gitea API access token used for authentication"
  type        = string
  sensitive   = true
}

variable "gitea_username" {
  description = "Gitea username that owns the repository"
  type        = string
}

variable "repository_name" {
  description = "Gitea repository name for this exam"
  type        = string
}

variable "is_private" {
  description = "Whether the repository is private"
  type        = bool
}

variable "auto_init" {
  description = "Whether the repository is automatically initialized"
  type        = bool
}

variable "repository_branch" {
  description = "Gitea repository branch"
  type        = string
}

variable "enable_push" {
  description = "Whether direct pushes to the protected branch are allowed"
  type        = bool
}

variable "require_signed_commits" {
  description = "Reject pushes to this branch if they are unsigned or unverifiable"
  type        = bool
}

variable "required_approvals" {
  description = "Reject pushes to this branch if they are unsigned or unverifiable"
  type        = number
}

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