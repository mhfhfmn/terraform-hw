resource "local_file" "ansible_inventory" {
  filename = "${path.module}/hosts.ini"
  content = templatefile("${path.module}/inventory.tftpl", {
    webservers = yandex_compute_instance.web
    databases  = [for _, object in yandex_compute_instance.db : object]
    storage    = [yandex_compute_instance.storage]
  })
}