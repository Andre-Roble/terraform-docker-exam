terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

resource "docker_network" "exam_network" {
  name = var.docker_network_name
}

resource "docker_volume" "exam_web_data" {
  name = var.docker_volume_name
}

resource "docker_image" "nginx" {
  name = var.nginx_image
}

resource "docker_image" "curl" {
  name = var.curl_image
}

resource "docker_container" "exam_web_server" {
  name  = var.docker_container_name
  image = docker_image.nginx.image_id

  ports {
    internal = var.docker_port
    external = var.nginx_host_port
  }

  networks_advanced {
    name = docker_network.exam_network.name
  }

  volumes {
    volume_name    = docker_volume.exam_web_data.name
    container_path = var.nginx_container_path
  }

  healthcheck {
    test = [
      "CMD",
      "curl",
      "-f",
      "http://localhost:${var.docker_port}"
    ]

    interval = var.healthcheck_interval
    timeout  = var.healthcheck_timeout
    retries  = var.healthcheck_retries
  }

  dynamic "labels" {
    for_each = var.container_labels
    content {
      label = labels.key
      value = labels.value
    }
  }
}

resource "docker_container" "exam_health_checker" {
  name  = var.health_checker_container_name
  image = docker_image.curl.image_id

  command = [
    "sh",
    "-c",
    "while true; do curl -sf http://${var.docker_container_name}:${var.docker_port} || echo 'Health check failed'; sleep ${var.health_check_interval_seconds}; done"
  ]

  networks_advanced {
    name = docker_network.exam_network.name
  }

  depends_on = [
    docker_container.exam_web_server
  ]

  dynamic "labels" {
    for_each = var.container_labels
    content {
      label = labels.key
      value = labels.value
    }
  }
}