# CLOUD-1

Cloud-1 is an automated deployment of an Inception-like WordPress infrastructure on a cloud server. The project uses Ansible to install Docker and deploy one container per service: WordPress, MariaDB, phpMyAdmin and Nginx. The site is accessible through HTTPS, its data is stored in persistent Docker volumes, and the same deployment can be used on several servers.

The project follows the requirements described in the [subject](./.docs/en.subject.pdf): the deployment must be automated on an Ubuntu 22.04-like server, the services must communicate through Docker, and only SSH, HTTP and HTTPS should be exposed publicly.

## Project structure

- `playbooks/deploy_all.yml`: main Ansible playbook
- `playbooks/roles/`: Ansible roles used during deployment
- `docker/`: Docker Compose file and Nginx configuration
- `inventories/`: local Vagrant and AWS hosts
- `vault.yml`: encrypted passwords and other secrets

## Installation

### Prerequisites

- Ansible
- Vagrant and VirtualBox (for the local deployment)
- Ansible Vault
- An SSH key configured for the AWS instances

Install the Ansible collection used by the project:

```bash
make requirements
```

The secrets used by the deployment must be present in `vault.yml`. If the file does not exist yet, create it with:

> ![TIPS]
> The password for the actual vault is `cloud-1` (no real secret like aws-creds are used)

```bash
ansible-vault create vault.yml
```

The vault contains the WordPress administrator credentials, the phpMyAdmin credentials and the database passwords.

### Local deployment with Vagrant

The local VM simulates an AWS EC2 instance and uses the IP `192.168.56.10`.

```bash
make vagrant-deploy
```

The command starts the VM, installs Docker, deploys the containers and configures WordPress. The generated certificate is self-signed, so the browser will display a security warning the first time.

To connect to the VM or stop it:

```bash
make ssh
make halt
```

To remove the VM completely:

```bash
make destroy
```

### AWS deployment

#### Launch an instance in the AWS console

> First go to the EC2 Instances menu and click `Launch instances`.
![launching](./.docs/assets/launch.png)

> Give the instance a name and choose Ubuntu for this project.
![configure-1](./.docs/assets/configure-1.png)

> Allow traffic for SSH, HTTP and HTTPS, then click `Generate a new key pair`.
![ports](./.docs/assets/ports.png)

> Choose a `name` for the key, use the `RSA` algorithm and select the `.pem` format.
![create-key](./.docs/assets/create-key.png)

> ![WARNING]
> You can download the key only once, so save it carefully, preferably in `~/.ssh/`.


The AWS hosts and their public IPs are defined in `inventories/aws/hosts.ini`. The SSH key used by this inventory must exist at `~/.ssh/cloud-1-key.pem`.

Check the SSH connection first:

```bash
make aws-ping
```

Deploy the application:

```bash
make aws-deploy
```

The deployment uses the public IP from the inventory to configure the WordPress URL and the self-signed TLS certificate.

## Useful project links

- **https://{ip}/**: WordPress blog
- **https://{ip}/wp-admin/**: WordPress administration login page
- **https://{ip}/wp-admin/install.php**: WordPress installation page
- **https://{ip}/phpmyadmin/**: phpMyAdmin database administration page

# Ansible

## Ansible playbook

```bash
# Run a playbook with an inventory and ask for the vault password
ansible-playbook -i <inventory_file_path> <playbook_file_path> --ask-vault-pass
```

The main playbook is `playbooks/deploy_all.yml`. It installs Docker, transfers the `docker/` folder to `/opt/docker`, creates the TLS and phpMyAdmin files, starts the services and initializes WordPress.

## Ansible Vault

- Blog: [Stéphane Robert - Ansible Vault](https://www.stephane-robert.info/docs/infra-as-code/gestion-de-configuration/ansible/secrets-vault/ansible-vault-introduction/)

### Create the vault
```bash
ansible-vault create vault.yml
```

### Edit the vault
```bash
ansible-vault edit vault.yml
```

### View the vault contents
```bash
ansible-vault view vault.yml
```

### Change the vault password
```bash
ansible-vault rekey vault.yml
```

## Ansible Galaxy

```bash
# Initialize a new role
ansible-galaxy init <role-name>
```

```bash
# Install the collection required by the project
ansible-galaxy collection install -r requirement.yml
```

## Docker

The stack contains MariaDB, WordPress, phpMyAdmin and Nginx. The `wpcli` service is only enabled when Ansible uses the `tools` profile.

On the target machine, the project is available in `/opt/docker`:

```bash
cd /opt/docker
docker compose ps
docker compose logs -f nginx
```

The persistent data is stored in the Docker volumes `db_data` and `wp_data`.

# AWS

## Useful AWS commands

```bash
# Move the SSH key
mv ~/Downloads/cloud-1-key.pem ~/.ssh/cloud-1-key.pem
# Set the correct permissions for the SSH key
chmod 400 ~/.ssh/cloud1-aws.pem
```

```bash
# Connect to an EC2 instance through SSH
ssh <user>@<public-ip> -i ~/.ssh/cloud-1-key.pem
```

## AWS instance management

#### Public IP behavior

- **REBOOT** -> keep the same IP
- **STOP -> START** -> change the IP
- **TERMINATE** -> delete the instance and its IP

> Reset the EC2 instance from the root directory in the AWS console.
![Reset an EC2 instance](./.docs/assets/reset.png)
