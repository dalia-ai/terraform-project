# Module Compute

Deploiement automatique des instances EC2 privees.

## Ressources
- Amazon Linux 2023
- Launch Template
- Auto Scaling Group
- Politique CPU
- Nginx

## Securite
- Aucune IP publique
- Aucun SSH public
- Stockage chiffre
- IMDSv2 obligatoire

## Entrees
project_name, environment, owner, instance_type,
private_app_subnet_ids, app_security_group_id,
target_group_arn, min_size, max_size,
desired_capacity et cpu_target_value.

## Sorties
- launch_template_id
- autoscaling_group_name
- ami_id

## Exemple

Voir environments/dev/main.tf.
