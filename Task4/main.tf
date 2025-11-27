terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 0.13"
}

provider "yandex" {
  token = var.token
  cloud_id                 = var.cloud_id
  folder_id                = var.folder_id
  zone                     = var.zone
}

data "yandex_compute_image" "default-linux" {
  family = var.image_name
}

resource "yandex_compute_disk" "linux-vm" {
  name =  "${var.name}-disk"
  type = var.disk_type
  zone = var.zone
  image_id = data.yandex_compute_image.default-linux.image_id
  size = var.disk_size
}

resource "yandex_compute_instance" "linux-vm" {
  name = var.name
  zone = var.zone

  resources {
    cores  = var.cores
    memory = var.memory
  }

  boot_disk {
    disk_id = yandex_compute_disk.linux-vm.id
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = var.nat
  }

  metadata = {
    ssh-keys = "user:${file("~/.ssh/id_rsa.pub")}"
  }
}
