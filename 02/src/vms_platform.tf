
### Первая VM

### variable "vm_web_name" {
###   type        = string
###   default     = "netology-develop-platform-web"
###   description = "VM name"
### }


variable "vm_resources" {
  description = "VM resources"
  type = map(object({
    platform_id   = string
    core          = number
    memory        = number
    core_fraction = number
    hdd_size      = number
    zone          = string
  }))
  default = {
    web = {
      platform_id   = "standard-v2"
      core          = 2
      memory        = 2
      core_fraction = 5
      hdd_size      = 5
      zone          = "ru-central1-a"
    }
    db = {
      platform_id   = "standard-v2"
      core          = 2
      memory        = 2
      core_fraction = 20
      hdd_size      = 5
      zone          = "ru-central1-d"
    }
  }
}

variable "network" {
  description = "network resources"
  type = map(object({
    name = string
    cidr = list(string)
  }))
  default = {
    web = {
      name = "develop"
      cidr = ["10.0.1.0/24"]
    }
    db = {
      name = "develop_db"
      cidr = ["10.0.2.0/24"]
    }
  }
}

variable "vm_metadata" {
  description = "metadata for vms"
  type        = map(any)
  default = {
    "serial-port-enable" = 1
    "ssh-keys"           = "ubuntu:ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBM3E8xWYpUSKZn0TbbTWwukpVros1KEHzDKw++9yKeT eddsa-key-20261208"
  }
}

### variable "vm_web_platform_id" {
###   type        = string
###   default     = "standard-v2"
###   description = "Platform ID"
### }

### variable "vm_web_cores" {
###   type        = number
###   default     = 2
###   description = "Numbers of CPU cores"
### }

### variable "vm_web_memory" {
###   type        = number
###   default     = 2
###   description = "Numbers of RAM GB"
### }

### variable "vm_web_core_fraction" {
###   type        = number
###   default     = 5
###   description = "Guaranteed percent of CPU"
### }

### Вторая VM

### variable "vm_db_name" {
###   type        = string
###   default     = "netology-develop-platform-db"
###   description = "VM name"
### }

### variable "vm_db_platform_id" {
###   type        = string
###   default     = "standard-v2"
###   description = "Platform ID"
### }

### variable "vm_db_cores" {
###   type        = number
###   default     = 2
###   description = "Numbers of CPU cores"
### }

### variable "vm_db_memory" {
###   type        = number
###   default     = 2
###   description = "Numbers of RAM GB"
### }

### variable "vm_db_core_fraction" {
###   type        = number
###   default     = 20
###   description = "Guaranteed percent of CPU"
### }

