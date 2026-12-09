locals {
    ssh_key = file("~/.ssh/id_rsa.pub")

    vm_metadata = merge(
        {
            "serial-port-enable" = 1
            "ssh-keys"           = "ubuntu:${local.ssh_key}"
        })
}