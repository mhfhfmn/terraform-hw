###cloud vars
### variable "token" {
###   type        = string
###   description = "OAuth-token; https://cloud.yandex.ru/docs/iam/concepts/authorization/oauth-token"
### }

variable "cloud_id" {
  type        = string
  default     = "b1gluljvekv3knc4dr3g"
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  default     = "b1gdq6ggomkcbotseose"
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}
variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network&subnet name"
}

### Блок перенесен в locals.tf
### variable "vm_metadata" {
###   description = "metadata for vms"
###   type        = map(any)
###   default = {
###     "serial-port-enable" = 1
###     "ssh-keys"           = "ubuntu:ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBM3E8xWYpUSKZn0TbbTWwukpVros1KEHzDKw++9yKeT eddsa-key-20261208"
###   }
### }

variable "vm_image_family" {
  type        = string
  default     = "ubuntu-2004-lts"
  description = "OS family"
}

variable "vm_preemptible" {
  type        = bool
  default     = true
  description = "Preemtible VM"
}