terraform {
  required_providers {
    libvirt = {
      source = "dmacvicar/libvirt"
      version = "0.9.1"
    }
  }
}

provider "libvirt" {
  uri = "qemu:///system"
  #uri = "qemu+ssh://root@192.168.254.48/system"
}

resource "libvirt_pool" "lab_pool" {
  name = "Lab Pool"
  type = "dir"
  target = {
    # Adding a / at the end of the pool breaks it
    path = "/mnt/nvme/VMS/pool"
  }
}

# VM resources
resource "libvirt_volume" "vm_disk" {
  for_each = var.vms

  name = "${var.lab_name}-${each.key}.qcow2"
  pool = libvirt_pool.lab_pool.name
  capacity = each.value.disk_gb * 1024 * 1024 * 1024
}
