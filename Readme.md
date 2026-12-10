# CLOUD-1

[Subject](./.docs/en.subject.pdf)


## Useful Links

- **https://{ip}/**          : wordpress blog
- **https://{ip}/wp-admin/** : login page
- **https://{ip}/wp-admin/install.php** : Wordpress install page 
- **https://{ip}/phpmyadmin/** : phpmyadmin page (databases administration)

---

## `Ansible`


## `AWS`

## Useful commands

```bash
# Move ssh key 
mv ~/Downloads/cloud1-aws.pem ~/.ssh/cloud1-aws.pem
# Set the correct permission for the ssh key
chmod 400 ~/.ssh/cloud1-aws.pem
```

```bash
# SSH to ec2
ssh <user>@<public-ip> -i ~/.ssh/cloud-1-key.pem
```

### Management 

#### Public IP behaviour :

- **REBOOT** -> keep the same IP
- **STOP->START** : Change the IP
- **TERMINATE** : Delete the IP

> Reset (root directory) `ec2` instance on aws console
![alt text](./.docs/assets/reset.png)


## `Vagrant`

