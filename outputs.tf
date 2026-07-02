output "repository_clone_url" {
  description = "HTTP clone URL of the created repository"
  value       = gitea_repository.terraform_docker_exam.clone_url
}

output "repository_web_url" {
  description = "Web URL of the created repository"
  value       = gitea_repository.terraform_docker_exam.html_url
}

output "nginx_container_id" {
  value = module.docker_app.nginx_container_id
}

output "health_checker_container_id" {
  value = module.docker_app.health_checker_container_id
}

output "network_id" {
  value = module.docker_app.network_id
}
