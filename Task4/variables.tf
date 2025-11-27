variable "cloud_id" {
  type = string
  default = "b1gg945c48tkufn23o7r"
}

variable "token" {
  type = string
}

variable "folder_id" {
  type = string
  # default
  default = "b1g3qujr55ron8joe4hj"
}

variable "image_name" {
  type = string
  # default
  default = "ubuntu-2204-lts"
}

variable "zone" {
  type    = string
  default = "ru-central1-a"
}

variable "nat" {
  type    = bool
  default = true
}

variable "name" {
  type    = string
  default = "test-vm"
}

variable "cores" {
  type    = number
  default = 2
}

variable "memory" {
  type    = number
  default = 2
}

variable "subnet_id" {
  type    = string
  default = "e9bnhrf6d0e1p0dki377"
}

variable disk_type {
  type    = string
  default = "network-hdd"
}

variable "disk_size" {
  type    = number
  default = 15
}

variable "image" {
  type    = string
  default = "ubuntu-2204-lts"
}

