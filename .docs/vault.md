# Vault documentation

-  Blog [Stéphane Robert - Vault Ansible](https://www.stephane-robert.info/docs/infra-as-code/gestion-de-configuration/ansible/secrets-vault/ansible-vault-introduction/)

### Création du vault
```bash
ansible-vault create vault.yml
```

### Modication du vault
```bash
ansible-vault edit vault.yml
```

### Voir le contenu du vaul
```bash
ansible-vault view vault.yml
```

### Modifier le mot de passe du vault
```bash
ansible-vault rekey vault.yml
```