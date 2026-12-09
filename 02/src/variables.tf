###cloud vars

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


### Создание имен ВМ

variable "project_owner" {
  type        = string
  default     = "netology"
  description = "project owner"
}

variable "project_zone" {
  type        = string
  default     = "develop"
  description = "VPC network & subnet name"
}

variable "project_suffix" {
  type        = string
  default     = "platform"
  description = "role suffix"
}

variable "vm_role_web" {
  type        = string
  default     = "web"
  description = "role web server"
}

variable "vm_role_db" {
  type        = string
  default     = "db"
  description = "role db server"
}



###ssh vars

### variable "vms_ssh_root_key" {
###   type        = string
###   default     = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBM3E8xWYpUSKZn0TbbTWwukpVros1KEHzDKw++9yKeT eddsa-key-20261208"
###   description = "ssh-keygen -t ed25519"
### }



### variable "default_zone" {
###   type        = string
###   default     = "ru-central1-a"
###   description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
### }

### variable "default_cidr" {
###   type        = list(string)
###   default     = ["10.0.1.0/24"]
###   description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
### }

### variable "vm_db_zone" {
###   ### На момент написания манифекста зона ru-central1-b недоступна
###   type        = string
###   default     = "ru-central1-d"
###   description = "VM zone"
### }

### variable "db_cidr" {
###   type        = list(string)
###   default     = ["10.0.2.0/24"]
###   description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
### }


### variable "vpc_db_name" {
###   type        = string
###   default     = "develop_db"
###   description = "VPC network & subnet name"
### }


