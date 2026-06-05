rgs = {

    rgs1 = {
        name = "herre"
        location = "eastus"
        managed_by = "prabhiji"
    }

    rgs2 = {
        name = "verre"
        location = "westus"
        managed_by = "prabhishyamji"
    }

    rgs3 = {
        name = "nyarre"
        location = "Centralus"
        managed_by = "prabhikrishnaji"
    }
}


strgs = {

    strgs1 = {

        name = "aastorage223"
        location = "eastus"
        resource_group_name = "rgs1"
        account_tier = "Standard"
        account_replication_type = "LRS"

    }

    strgs2 = {

        name = "aavstorage2234"
        location = "westus"
        resource_group_name = "rgs2"
        account_tier = "Standard"
        account_replication_type = "LRS"
        
    }

    strgs3 = {

        name = "aanstorage2235"
        location = "Centralus"
        resource_group_name = "rgs3"
        account_tier = "Standard"
        account_replication_type = "LRS"
        
    }
}


vnetrs = {

    vnetrs1 = {

        name = "vnet-dev-aaa"
        location = "eastus"
        resource_group_name ="rgs1"
        address_space = ["10.1.0.0/16"]
    }

    vnetrs2 = {

        name = "vnet-prod-aaa"
        location = "westus"
        resource_group_name ="rgs2"
        address_space = ["10.2.0.0/16"]
    }

    vnetrs3 = {

        name = "vnet-uat-aaa"
        location = "Centralus"
        resource_group_name ="rgs3"
        address_space = ["10.3.0.0/16"]
    }
}


subnetrs = {

    subnetrs1 = {
        name = "subnet-prod-aaa"
        resource_group_name = "rgs1"
        virtual_network_name = "vnetrs1"
        address_prefixes = ["10.1.1.0/24"]
    }

    subnetrs2 = {
        name = "subnet-prod-aaa2"
        resource_group_name = "rgs1"
        virtual_network_name = "vnetrs1"
        address_prefixes = ["10.1.2.0/24"]
    }

     subnetrs3 = {
        name = "subnet-dev-aaa"
        resource_group_name = "rgs2"
        virtual_network_name = "vnetrs2"
        address_prefixes = ["10.2.1.0/24"]
    }

    subnetrs4 = {
        name = "subnet-dev-aaa2"
        resource_group_name = "rgs2"
        virtual_network_name = "vnetrs2"
        address_prefixes = ["10.2.2.0/24"]
    }

    
     subnetrs5 = {
        name = "subnet-uat-aaa1"
        resource_group_name = "rgs3"
        virtual_network_name = "vnetrs3"
        address_prefixes = ["10.3.1.0/24"]
    }

    subnetrs6 = {
        name = "subnet-uat-aaa2"
        resource_group_name = "rgs3"
        virtual_network_name = "vnetrs3"
        address_prefixes = ["10.3.2.0/24"]
    }
}