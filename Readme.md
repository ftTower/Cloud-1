# CLOUD-1

[Subject](./.docs/en.subject.pdf)

Todo:

- transformer playbook en roles
- set le nom de domaine + https
- aws inventory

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


> Reset ec2 instance on aws
![alt text](./.docs/assets/reset.png)