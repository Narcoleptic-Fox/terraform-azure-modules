# virtual network

```hcl
module "network" {
  source = "git::https://github.com/Narcoleptic-Fox/terraform-azure-modules.git//modules/networking/virtual-network?ref=v0.1.0"
  # ...
}
```

Creates an Azure virtual network, subnets, and per-subnet network security groups.
