# Module Database

Deploiement d'une base de donnees RDS MySQL.

## Ressources

- DB Subnet Group
- DB Parameter Group
- Instance Amazon RDS MySQL
- Mot de passe gere par AWS Secrets Manager

## Securite

- Sous-reseaux prives
- Aucun acces public
- Chiffrement du stockage
- Connexions TLS obligatoires
- Acces limite au Security Group applicatif

## Variables

- project_name
- environment
- private_db_subnet_ids
- db_security_group_id
- db_instance_class
- allocated_storage
- db_name
- db_username
- multi_az
- backup_retention_period

## Outputs

- db_identifier
- db_endpoint
- db_address
- db_port
- db_name

## Exemple

Voir environments/dev/main.tf.
