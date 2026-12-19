terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

locals {
  name = "illia-${var.env}"
}

resource "docker_network" "net" {
  name = "${local.name}-net"
}

resource "docker_volume" "db" {
  name = "${local.name}-db-data"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_image" "app" {
  name         = var.image
  keep_locally = true
}

resource "docker_container" "db" {
  name  = "${local.name}-db"
  image = docker_image.postgres.image_id
  env   = ["POSTGRES_PASSWORD=${var.db_password}"]

  networks_advanced {
    name = docker_network.net.name
  }

  volumes {
    volume_name    = docker_volume.db.name
    container_path = "/var/lib/postgresql/data"
  }
}

resource "docker_container" "app" {
  count    = 2
  name     = "${local.name}-app-${count.index}"
  hostname = "${local.name}-app-${count.index}"
  image    = docker_image.app.image_id

  env = [
    "APP_ENV=${var.env}",
    "APP_SECRET=${var.app_secret}",
    "CAT_GREETING=${var.cat_greeting}",
    "DATABASE_URL=postgresql://postgres:${var.db_password}@${docker_container.db.name}:5432/postgres",
    "IMAGE_DIGEST=${split("@", var.image)[1]}",
  ]

  networks_advanced {
    name = docker_network.net.name
  }
}

resource "docker_container" "gateway" {
  name  = "${local.name}-gateway"
  image = docker_image.nginx.image_id

  upload {
    file = "/etc/nginx/conf.d/default.conf"
    content = templatefile("${path.module}/nginx.conf.tftpl", {
      backends = docker_container.app[*].name
    })
  }

  networks_advanced {
    name = docker_network.net.name
  }

  networks_advanced {
    name = "illia-edge"
  }

  lifecycle {
    replace_triggered_by = [docker_container.app]
  }
}
