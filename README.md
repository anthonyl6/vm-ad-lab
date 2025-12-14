# Virtualize AD Environment
This project is a series of scripts utilizing libvirt and terraform to automatically provision a virtualized enterprise ad environment on a single computer.

# System Requirements
Ram: 32gb
Storage: 200gb

# VM Infrastructure
[ Linux Host (Attacker) ]
          |
      (NAT / Bridge)
          |
     ┌───────────┐
     │  Firewall │  ← pfSense / OPNsense
     └─────┬─────┘
           │
  ┌────────┴─────────┐
  │                  │
[ DMZ Network ]   [ Internal Network ]
  │                  │
[ Web Server ]    [ Domain Controller ]
                 [ File Server ]
                 [ Win10 Client ]


# Auto Install
By selecting auto install, each vm will be configured and installed in your specified pool location. Credentials will be randomized and output to a file.

# Provided Disk Images
You can provide disk images to deploy with preconfigured OSs.

# SSH Manager
The python app will automatically ssh to each VM and keep the sessions open for easy access. This can be disabled.
If you are using auto install, it will automatically be configured.
If you are providing your own disk images, then you will have to provide ssh keys or username/password for each VM.