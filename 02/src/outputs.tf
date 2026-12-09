output "vm_info" {
  description = "output data"
  value = {
    web = {
      name   = yandex_compute_instance.platform.name
      ext_ip = yandex_compute_instance.platform.network_interface[0].nat_ip_address
      fqdn   = yandex_compute_instance.platform.fqdn
    }
    db = {
      name   = yandex_compute_instance.db.name
      ext_ip = yandex_compute_instance.db.network_interface[0].nat_ip_address
      fqdn   = yandex_compute_instance.db.fqdn
    }
  }
}