terraform{
    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = "5.10.0"
        }
    }
    backend "azurerm" {
        resource_group_name  = "B18G64_RG"
        storage_account_name = "b18g64storageaccount"  # <- use module output
        container_name       = "b18g64container"
        key                  = "b18g64.tf"  
    }
}

provider "azurerm" {
  features {}
}