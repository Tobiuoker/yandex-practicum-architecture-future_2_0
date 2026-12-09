module "vm" {
  source = "../../modules/vm"

  vm_name   = var.vm_name
  cores     = var.cores
  memory    = var.memory
  disk_name = var.disk_name
  disk_size = var.disk_size
  subnet_id = var.subnet_id
  ssh_key   = file(pathexpand(var.ssh_key_path))
}
