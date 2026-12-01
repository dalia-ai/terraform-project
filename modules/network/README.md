
## Ressources

- VPC
- Deux sous-reseaux publics
- Deux sous-reseaux prives applicatifs
- Deux sous-reseaux prives DB
- Internet Gateway
- NAT Gateway
- Elastic IP
- Tables de routage

## Variables

| Variable | Description |
|---|---|
| project_name | Nom du projet |
| environment | dev, test ou prod |
| vpc_cidr | Bloc CIDR du VPC |
| availability_zones | Deux zones AWS distinctes |
| single_nat_gateway | Utiliser une seule NAT |

## Outputs

- vpc_id
- vpc_cidr
- public_subnet_ids
- private_app_subnet_ids
- private_db_subnet_ids
- nat_gateway_ids
- availability_zones

## Exemple

    module "network" {
      source = "../../modules/network"

      project_name        = "cloud5"
      environment         = "dev"
      vpc_cidr            = "10.20.0.0/16"
      availability_zones  = ["us-east-1a", "us-east-1b"]
      single_nat_gateway  = true
    }