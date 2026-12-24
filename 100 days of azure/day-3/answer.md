azure-client ~ ➜ az vm create \
> --resource-group kml_rg_main-2c41bf42c9a84b9d \
> --name datacenter-vm \
> --image Ubuntu2204 \
> --size Standard_B2ls_v2 \
> --admin-username azureuser \
> --os-disk-size-gb 30 \
> --generate-ssh-keys \
> --storage-sku Standard_LRS

SSH key files '/root/.ssh/id_rsa' and '/root/.ssh/id_rsa.pub' have been generated under ~/.ssh to allow SSH access to the VM. If using machines without permanent storage, back up your keys to a safe location.
{
  "fqdns": "",
  "id": "/subscriptions/f0c3bcdd-5ce2-4fa0-8cf3-41559747512b/resourceGroups/kml_rg_main-2c41bf42c9a84b9d/providers/Microsoft.Compute/virtualMachines/datacenter-vm",
  "location": "eastus",
  "macAddress": "38-33-C5-F0-37-4A",
  "powerState": "VM running",
  "privateIpAddress": "10.0.0.4",
  "publicIpAddress": "20.102.127.21",
  "resourceGroup": "kml_rg_main-2c41bf42c9a84b9d",
  "zones": ""
}

azure-client ~ ➜  az vm list
[
  {
    "additionalCapabilities": null,
    "applicationProfile": null,
    "availabilitySet": null,
    "billingProfile": null,
    "capacityReservation": null,
    "diagnosticsProfile": null,
    "etag": "\"1\"",
    "evictionPolicy": null,
    "extendedLocation": null,
    "extensionsTimeBudget": null,
    "hardwareProfile": {
      "vmSize": "Standard_B2ls_v2",
      "vmSizeProperties": null
    },
    "host": null,
    "hostGroup": null,
    "id": "/subscriptions/f0c3bcdd-5ce2-4fa0-8cf3-41559747512b/resourceGroups/KML_RG_MAIN-2C41BF42C9A84B9D/providers/Microsoft.Compute/virtualMachines/datacenter-vm",
    "identity": null,
    "instanceView": null,
    "licenseType": null,
    "location": "eastus",
    "managedBy": null,
    "name": "datacenter-vm",
    "networkProfile": {
      "networkApiVersion": null,
      "networkInterfaceConfigurations": null,
      "networkInterfaces": [
        {
          "deleteOption": null,
          "id": "/subscriptions/f0c3bcdd-5ce2-4fa0-8cf3-41559747512b/resourceGroups/kml_rg_main-2c41bf42c9a84b9d/providers/Microsoft.Network/networkInterfaces/datacenter-vmVMNic",
          "primary": null,
          "resourceGroup": "kml_rg_main-2c41bf42c9a84b9d"
        }
      ]
    },
    "osProfile": {
      "adminPassword": null,
      "adminUsername": "azureuser",
      "allowExtensionOperations": true,
      "computerName": "datacenter-vm",
      "customData": null,
      "linuxConfiguration": {
        "disablePasswordAuthentication": true,
        "enableVmAgentPlatformUpdates": true,
        "patchSettings": {
          "assessmentMode": "ImageDefault",
          "automaticByPlatformSettings": null,
          "patchMode": "ImageDefault"
        },
        "provisionVmAgent": true,
        "ssh": {
          "publicKeys": [
            {
              "keyData": "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDFnXGahPmsQKhf6W3usSDaoBnaQ2Xv5+j42BXzi8srstV44Wohrw3zIgKR92F6bTHf7z10aMcooMqjGgH/CiS7fFgNyRqwnxsmYMNXRrFtoObNFV9DfR787sgNET29/aS5r9kLCYlnDJ2/09xQdXQfX+m0oV38wKrhr+IJ9v9Vq2oXbcqKxn50p1BAolLFntCnAF2nUjl0Gg7IVLDzuS6hnT0rBsLvWT1xrPdIqhq96PkNzAV8wKZkAxvSB4wUflfKxaJdvjrycYnPenl2j6brA4hSdaSVL5mMRPq1N5lQGFTEy8qAIdlo0lXBxHxb75bDtdaVEsa5w7N37g/V+teH",
              "path": "/home/azureuser/.ssh/authorized_keys"
            }
          ]
        }
      },
      "requireGuestProvisionSignal": true,
      "secrets": [],
      "windowsConfiguration": null
    },
    "plan": null,
    "platformFaultDomain": null,
    "priority": null,
    "provisioningState": "Succeeded",
    "proximityPlacementGroup": null,
    "resourceGroup": "KML_RG_MAIN-2C41BF42C9A84B9D",
    "resources": null,
    "scheduledEventsPolicy": null,
    "scheduledEventsProfile": null,
    "securityProfile": {
      "encryptionAtHost": null,
      "encryptionIdentity": null,
      "proxyAgentSettings": null,
      "securityType": "TrustedLaunch",
      "uefiSettings": {
        "secureBootEnabled": true,
        "vTpmEnabled": true
      }
    },
    "storageProfile": {
      "dataDisks": [],
      "diskControllerType": "SCSI",
      "imageReference": {
        "communityGalleryImageId": null,
        "exactVersion": "22.04.202612120",
        "id": null,
        "offer": "0001-com-ubuntu-server-jammy",
        "publisher": "Canonical",
        "sharedGalleryImageId": null,
        "sku": "22_04-lts-gen2",
        "version": "latest"
      },
      "osDisk": {
        "caching": "ReadWrite",
        "createOption": "FromImage",
        "deleteOption": "Detach",
        "diffDiskSettings": null,
        "diskSizeGb": 30,
        "encryptionSettings": null,
        "image": null,
        "managedDisk": {
          "diskEncryptionSet": null,
          "id": "/subscriptions/f0c3bcdd-5ce2-4fa0-8cf3-41559747512b/resourceGroups/kml_rg_main-2c41bf42c9a84b9d/providers/Microsoft.Compute/disks/datacenter-vm_disk1_5e05cea9bda3427c8ecadbc35130110a",
          "resourceGroup": "kml_rg_main-2c41bf42c9a84b9d",
          "securityProfile": null,
          "storageAccountType": "Standard_LRS"
        },
        "name": "datacenter-vm_disk1_5e05cea9bda3427c8ecadbc35130110a",
        "osType": "Linux",
        "vhd": null,
        "writeAcceleratorEnabled": null
      }
    },
    "tags": {},
    "timeCreated": "2026-12-24T07:33:37.909097+00:00",
    "type": "Microsoft.Compute/virtualMachines",
    "userData": null,
    "virtualMachineScaleSet": null,
    "vmId": "5bec09f7-5375-44e2-ab1b-e43a31522177",
    "zones": null
  }
]