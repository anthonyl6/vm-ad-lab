variable "lab_name" {
  description = "Name prefix for all lab resources"
  type        = string
  default     = "adlab"
}

variable "ssh_public_key" {
  description = "SSH public key injected into all VMs"
  type        = string
}

variable "vm_storage_pool" {
  description = "libvirt storage pool name"
  type        = string
  default     = "default"
}

variable "networks" {
  description = "Lab network definitions"
  type = map(object({
    cidr = string
  }))
  default = {
    wan = {
      cidr = "192.168.100.0/24"
    }
    dmz = {
      cidr = "10.10.10.0/24"
    }
    internal = {
      cidr = "10.20.20.0/24"
    }
  }
}

variable "vms" {
  description = "VM definitions for the lab"
  type = map(object({
    os_type   = string   # linux | windows-server | windows-client | pfsense
    role      = string
    vcpu      = number
    memory_mb = number
    disk_gb   = number
    networks  = list(string)
    autostart = bool
  }))

  default = {
    # ======================
    # Firewall
    # ======================
    fw01 = {
      os_type   = "pfsense"
      role      = "firewall"
      vcpu      = 2
      memory_mb = 4096
      disk_gb   = 20
      networks  = ["wan", "dmz", "internal"]
      autostart = true
    }

    # ======================
    # DMZ
    # ======================
    web01 = {
      os_type   = "linux"
      role      = "dmz-web"
      vcpu      = 1
      memory_mb = 2048
      disk_gb   = 20
      networks  = ["dmz"]
      autostart = true
    }

    # ======================
    # Active Directory
    # ======================
    dc01 = {
      os_type   = "windows-server"
      role      = "domain-controller"
      vcpu      = 2
      memory_mb = 8192
      disk_gb   = 60
      networks  = ["internal"]
      autostart = true
    }

    # ======================
    # Internal Servers
    # ======================
    fs01 = {
      os_type   = "windows-server"
      role      = "file-server"
      vcpu      = 2
      memory_mb = 4096
      disk_gb   = 80
      networks  = ["internal"]
      autostart = false
    }

    app01 = {
      os_type   = "windows-server"
      role      = "app-server"
      vcpu      = 2
      memory_mb = 4096
      disk_gb   = 60
      networks  = ["internal"]
      autostart = false
    }

    sql01 = {
      os_type   = "windows-server"
      role      = "sql-server"
      vcpu      = 2
      memory_mb = 6144
      disk_gb   = 100
      networks  = ["internal"]
      autostart = false
    }

    # ======================
    # Workstations
    # ======================
    win10-01 = {
      os_type   = "windows-client"
      role      = "user-workstation"
      vcpu      = 2
      memory_mb = 4096
      disk_gb   = 50
      networks  = ["internal"]
      autostart = true
    }
  }
}

variable "os_images" {
  description = "Base images or ISOs per OS type"
  type = map(object({
    iso = string
    disk_path = string
  }))
  default = {
    linux = {
      iso = "/mnt/nvme/VMS/debian/debian-live-13.2.0-amd64-standard.iso"
      disk_path = "/mnt/nvme/VMS/debian/"
    }
    windows-server = {
      iso = "/mnt/nvme/VMS/windows/SERVER_EVAL_x64FRE_en-us.iso"
      disk_path = "/mnt/nvme/VMS/windows/"
    }
    windows-client = {
      iso = "/mnt/nvme/VMS/windows/Win11_25H2_English_x64.iso"
      disk_path = "/mnt/nvme/VMS/windows/"
    }
    pfsense = {
      iso = "/mnt/nvme/VMS/pfsense/netgate-installer-v1.1.1-RELEASE-amd64.iso"
      disk_path = "/mnt/nvme/VMS/pfsense/"
    }
  }
}

variable "windows_admin_password" {
  description = "Local Administrator password for Windows VMs"
  type        = string
  sensitive   = true
}

variable "linux_username" {
  type    = string
  default = "lab"
}