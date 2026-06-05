resource"azurerm_resource_group""rs"{
    for_each = var.rgs 
    name = each.value.name
    location = each.value.location
    managed_by = each.value.managed_by
}


resource "azurerm_storage_account" "stgs" {
    for_each = var.strgs

    name = each.value.name
    location = each.value.location
    resource_group_name = azurerm_resource_group.rs[each.value.resource_group_name].name
    account_tier = each.value.account_tier
    account_replication_type = each.value.account_replication_type
  
}

resource"azurerm_virtual_network""vnetrs"{

    for_each = var.vnetrs
    name = each.value.name
    location = each.value.location
    resource_group_name = azurerm_resource_group.rs[each.value.resource_group_name].name
    address_space = each.value.address_space
}

resource "azurerm_subnet" "subnetrs" {
    for_each = var.subnetrs
    name = each.value.name
    resource_group_name = azurerm_resource_group.rs[each.value.resource_group_name].name
    virtual_network_name = azurerm_virtual_network.vnetrs[each.value.virtual_network_name].name
    address_prefixes     = each.value.address_prefixes

  
}