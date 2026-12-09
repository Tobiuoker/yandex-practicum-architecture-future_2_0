data "yandex_vpc_subnet" "selected" {
  subnet_id = var.subnet_id
}

data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2204-lts"
}

resource "yandex_compute_disk" "compute_disk" {
  name     = var.disk_name
  type     = "network-ssd"
  zone     = data.yandex_vpc_subnet.selected.zone
  size     = var.disk_size
  image_id = data.yandex_compute_image.ubuntu.id
}

resource "yandex_compute_instance" "compute_instance" {
  name        = var.vm_name
  platform_id = "standard-v3"
  zone        = data.yandex_vpc_subnet.selected.zone

  resources {
    cores  = var.cores
    memory = var.memory
  }

  boot_disk {
    disk_id = yandex_compute_disk.compute_disk.id
  }

  network_interface {
    subnet_id = var.subnet_id
  }

  metadata = {
    ssh-keys = "ubuntu:${var.ssh_key}"
  }
}
