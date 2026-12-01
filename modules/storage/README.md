# Module Storage

Configuration du stockage S3 applicatif.

## Fonctionnalites

- Versioning
- Chiffrement AES256
- Blocage des acces publics
- Suppression des anciennes versions apres 90 jours
- Suppression des uploads incomplets apres 7 jours

## Variables

- bucket_name
- noncurrent_expiration_days

## Outputs

- bucket_name
- bucket_arn

## Limitation AWS Academy

Le bucket est cree manuellement en raison
des restrictions SCP sur Object Lock.

Terraform gere les configurations du bucket.

## Exemple

    module "storage" {
      source = "../../modules/storage"
      bucket_name = "nom-du-bucket-existant"
    }
