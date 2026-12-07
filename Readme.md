# CLOUD-1

Todo:

- transformer playbook en roles
- set le nom de domaine + https
- vault
- wp init (check)
- vagrant
- aws inventory
- comunity docker decalre as requirement

<!-- - utiliser terraform pour le deploiement -->

```
Cloud-1/

├── Vagrantfile                 # Définition VM locale
│
├── inventories/                # Dossier regroupant différents environnements
│   ├── local/
│   │   └── hosts.ini               # Inventaire pointant vers Vagrant (192.168.56.10)
│   └── aws/
│       └── hosts.ini               # Inventaire pointant vers IPs EC2
│
├── group_vars/                 # Variables appliquées automatiquement à un groupe d'hôtes
│   ├── all.yml                     # Variables communes à tous les serveurs (ex: timezone, paquets de base)
│   └── aws_ec2.yml                 # Variables spécifiques au groupe [aws_ec2] (ex: port_http: 80)
│
├── playbooks/                  # Vos points d'entrée (déploiement et maintenance)
│   ├── site.yml                    # Playbook maître qui déploie toute l'infrastructure
│   ├── webservers.yml              # Déploiement spécifique du serveur web
│   └── maintenance.yml             # Tâches d'entretien (mises à jour OS, nettoyage)
│
└── roles/                      # Briques réutilisables et modulaires (le cœur d'Ansible)
        └── nginx/                  # Exemple d'un rôle dédié à Nginx
        ├── tasks/
        │   └── main.yml                # Liste des tâches (installation, copie config)
        ├── handlers/
        │   └── main.yml                # Actions déclenchées sur changement (ex: reload nginx)
        ├── templates/
        │   └── nginx.conf.j2           # Fichiers de config dynamiques (Jinja2)
        ├── files/
        │   └── index.html              # Fichiers statiques à copier tels quels
        └── defaults/
            └── main.yml                # Variables par défaut du rôle (surchargeables dans group_vars)
```


### AWS


>**REBOOT** : conserve l'ip publique

>**STOP->START** : changement d'ip publique

>**TERMINATE** : supprime definitivement l'ip publique


## Commandes utiles

```bash
ssh <user>@<ip publique> -i ~/.ssh/cloud-1-key.pem
```

- Déplacement de la clé ssh aws
```bash
mv ~/Downloads/cloud1-aws.pem ~/.ssh/cloud1-aws.pem
chmod 400 ~/.ssh/cloud1-aws.pem
```

