resource "yandex_vpc_network" "develop" {
  name = var.network["web"].name
}
resource "yandex_vpc_subnet" "develop" {
  name           = var.network["web"].name
  zone           = var.vm_resources["web"].zone
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = var.network["web"].cidr
}


resource "yandex_vpc_network" "develop_db" {
  name = var.network["db"].name
}

resource "yandex_vpc_subnet" "develop_db" {
  name           = var.network["db"].name
  zone           = var.vm_resources["db"].zone
  network_id     = yandex_vpc_network.develop_db.id
  v4_cidr_blocks = var.network["db"].cidr
}


data "yandex_compute_image" "ubuntu" {
  family = var.vm_image_family
}

### Первая ВМ

resource "yandex_compute_instance" "platform" {
  name        = local.web_instance_name
  platform_id = var.vm_resources["web"].platform_id
  zone        = var.vm_resources["web"].zone
  resources {
    cores         = var.vm_resources["web"].core
    memory        = var.vm_resources["web"].memory
    core_fraction = var.vm_resources["web"].core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
    }
  }

  scheduling_policy {
    preemptible = var.vm_preemptible
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.develop.id
    nat       = true
  }

  metadata = var.vm_metadata

}

### Вторая ВМ

resource "yandex_compute_instance" "db" {
  name        = local.db_instance_name
  platform_id = var.vm_resources["db"].platform_id
  zone        = var.vm_resources["db"].zone
  resources {
    cores         = var.vm_resources["db"].core
    memory        = var.vm_resources["db"].memory
    core_fraction = var.vm_resources["db"].core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
    }
  }

  scheduling_policy {
    preemptible = var.vm_preemptible
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.develop_db.id
    nat       = true
  }

  metadata = var.vm_metadata

}
