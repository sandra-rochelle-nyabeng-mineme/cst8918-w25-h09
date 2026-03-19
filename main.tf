resource "azurerm_resource_group" "rg" {
  name     = "rg-aks-h09"
  location = "Canada Central"
}

resource "azurerm_kubernetes_cluster" "app" {
  name                = "aks-h09-cluster"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "aks-h09"

  default_node_pool {
    name       = "default"
    node_count = 1
    vm_size    = "Standard_B2s"

    enable_auto_scaling = true
    min_count           = 1
    max_count           = 3
  }

  identity {
    type = "SystemAssigned"
  }

  kubernetes_version = null
}