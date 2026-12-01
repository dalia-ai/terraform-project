## Ressources

- Security Group du Load Balancer
- Security Group des instances EC2
- Security Group de la base de donnees RDS
- Regles entrantes et sortantes

## Variables

| Variable | Description |
|---|---|
| project_name | Nom du projet |
| environment | Environnement |
| vpc_id | Identifiant du VPC |
| enable_https | Activation du trafic HTTPS |

## Outputs

- alb_security_group_id
- app_security_group_id
- db_security_group_id

## Regles de securite

- Internet vers ALB : HTTP 80
- ALB vers EC2 : HTTP 80
- EC2 vers RDS : MySQL 3306
- Aucun acces SSH public
- Aucune connexion publique vers RDS
- Sorties EC2 limitees aux besoins applicatifs

## Exemple

    module "security" {
      source       = "../../modules/security"
      project_name = "cloud5"
      environment  = "dev"
      vpc_id       = module.network.vpc_id
      enable_https = false
    }

## Limites AWS Academy

Les roles IAM existants seront reutilises
selon les permissions du Learner Lab.