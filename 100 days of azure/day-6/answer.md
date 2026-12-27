Created VM network with the subnet in UI

After creating the VM network

azure-client ~ ➜  az network vnet list
[
  {
    "addressSpace": {
      "addressPrefixes": [
        "10.0.0.0/16"
      ]
    },
    "enableDdosProtection": false,
    "encryption": {
      "enabled": false,
      "enforcement": "AllowUnencrypted"
    },
    "etag": "W/\"0aa4e13f-6a65-47e7-925e-4219ec859f82\"",
    "id": "/subscriptions/f0c3bcdd-5ce2-4fa0-8cf3-41559747512b/resourceGroups/kml_rg_main-65718d0c80d342a9/providers/Microsoft.Network/virtualNetworks/nautilus-vnet",
    "location": "eastus",
    "name": "nautilus-vnet",
    "privateEndpointVNetPolicies": "Disabled",
    "provisioningState": "Succeeded",
    "resourceGroup": "kml_rg_main-65718d0c80d342a9",
    "resourceGuid": "92fb9253-6a87-4a29-9c53-c11f64348c1a",
    "subnets": [
      {
        "addressPrefixes": [
          "10.0.0.0/24"
        ],
        "defaultOutboundAccess": false,
        "delegations": [],
        "etag": "W/\"0aa4e13f-6a65-47e7-925e-4219ec859f82\"",
        "id": "/subscriptions/f0c3bcdd-5ce2-4fa0-8cf3-41559747512b/resourceGroups/kml_rg_main-65718d0c80d342a9/providers/Microsoft.Network/virtualNetworks/nautilus-vnet/subnets/nautilus-subnet",
        "name": "nautilus-subnet",
        "privateEndpointNetworkPolicies": "Disabled",
        "privateLinkServiceNetworkPolicies": "Enabled",
        "provisioningState": "Succeeded",
        "resourceGroup": "kml_rg_main-65718d0c80d342a9",
        "type": "Microsoft.Network/virtualNetworks/subnets"
      }
    ],
    "tags": {},
    "type": "Microsoft.Network/virtualNetworks",
    "virtualNetworkPeerings": []
  }
]
