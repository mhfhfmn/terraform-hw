variable "each_vm" {
  type = list(object({
    vm_name       = string
    cpu           = number
    ram           = number
    disk_volume   = number
    core_fraction = number
    platform_id   = string
  }))
  default = [
    { vm_name = "main",    cpu = 4, ram = 4, disk_volume = 10, core_fraction = 5, platform_id = "standard-v2" },
    { vm_name = "replica", cpu = 2, ram = 2, disk_volume = 5, core_fraction = 5, platform_id = "standard-v2" }
  ]
}

resource "yandex_compute_instance" "db" {
  for_each = { for vm in var.each_vm : vm.vm_name => vm }

  name = each.value.vm_name
  hostname = each.value.vm_name
  platform_id = each.value.platform_id

  resources {
    cores  = each.value.cpu
    memory = each.value.ram
    core_fraction = each.value.core_fraction
  }

  scheduling_policy {
    preemptible = var.vm_preemptible
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = each.value.disk_volume
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.develop.id
    nat       = true
  }

  metadata = local.vm_metadata
}