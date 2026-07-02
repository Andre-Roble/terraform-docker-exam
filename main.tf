terraform {
  required_version = ">= 1.5"
  required_providers {
    gitea = {
      source  = "go-gitea/gitea"
      version = "~> 0.6"
    }
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "gitea" {
  base_url = var.gitea_base_url
  token    = var.gitea_token
}

provider "docker" {}

resource "gitea_repository" "terraform_docker_exam" {
  username  = var.gitea_username
  name      = var.repository_name
  private   = var.is_private
  auto_init = var.auto_init
}

resource "gitea_repository_branch_protection" "main_protection" {
  name                   = gitea_repository.terraform_docker_exam.name
  rule_name              = var.repository_branch
  username               = var.gitea_username
  enable_push            = var.enable_push
  require_signed_commits = var.require_signed_commits
  required_approvals     = var.required_approvals
}

module "docker_app" {
  source = "./modules/docker-app"

  docker_network_name           = var.docker_network_name
  docker_volume_name            = var.docker_volume_name
  docker_container_name         = var.docker_container_name
  health_checker_container_name = var.health_checker_container_name

  nginx_image = var.nginx_image
  curl_image  = var.curl_image

  docker_port     = var.docker_port
  nginx_host_port = var.nginx_host_port

  nginx_container_path = var.nginx_container_path

  healthcheck_interval = var.healthcheck_interval
  healthcheck_timeout  = var.healthcheck_timeout
  healthcheck_retries  = var.healthcheck_retries

  health_check_interval_seconds = var.health_check_interval_seconds

  container_labels = var.container_labels
}