variable "vm_name" {
  description = "Название виртуальной машины"
  type        = string
}

variable "cores" {
  description = "Количество ядер процессора"
  type        = number
}

variable "memory" {
  description = "Объём RAM в ГБ"
  type        = number
}

variable "disk_name" {
  description = "Название диска"
  type        = string
}

variable "disk_size" {
  description = "Размер диска в ГБ"
  type        = number
}

variable "subnet_id" {
  description = "Идентификатор подсети"
  type        = string
}

variable "ssh_key" {
  description = "Публичный SSH-ключ"
  type        = string
}
