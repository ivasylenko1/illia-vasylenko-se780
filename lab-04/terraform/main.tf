terraform {
  required_version = ">= 1.9"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.9.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.9.1"
    }
  }
}

provider "docker" {
  host = var.docker_host
}

resource "docker_network" "net" {
  name = "${var.name}-net"
}

resource "docker_volume" "db" {
  name = "${var.name}-db-data"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "random_password" "db" {
  length  = 24
  special = false
}

resource "docker_container" "db" {
  name  = "${var.name}-db"
  image = docker_image.postgres.image_id
  env   = ["POSTGRES_PASSWORD=${random_password.db.result}"]

  networks_advanced {
    name = docker_network.net.name
  }

  volumes {
    volume_name    = docker_volume.db.name
    container_path = "/var/lib/postgresql/data"
  }
}

resource "docker_container" "web" {
  count    = var.replicas
  name     = "${var.name}-web-${count.index}"
  hostname = "${var.name}-web-${count.index}"
  image    = docker_image.nginx.image_id

  upload {
    file    = "/etc/nginx/conf.d/default.conf"
    content = file("${path.module}/web.conf")
  }

  upload {
    file        = "/usr/share/nginx/html/meme.jpg"
    source      = "${path.module}/meme.jpg"
    source_hash = filemd5("${path.module}/meme.jpg")
  }

  networks_advanced {
    name = docker_network.net.name
  }
}

resource "docker_container" "gateway" {
  name  = "${var.name}-gateway"
  image = docker_image.nginx.image_id

  upload {
    file = "/etc/nginx/conf.d/default.conf"
    content = templatefile("${path.module}/nginx.conf.tftpl", {
      backends = docker_container.web[*].name
    })
  }

  networks_advanced {
    name = docker_network.net.name
  }

  ports {
    internal = 80
    external = var.port
    ip       = var.bind_ip
  }
}
