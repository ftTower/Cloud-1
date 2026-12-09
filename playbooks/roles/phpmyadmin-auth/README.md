Role Name
=========

This role generates the phpMyAdmin `htpasswd` entry and installs the `htpasswd` file.

Requirements
------------

The following variables are required in your Ansible Vault:

`VAULT_PMA_SALT: ""`
`VAULT_WP_PASSWORD: ""`
`VAULT_PMA_USER: ""`

Role Variables
--------------

`dst_docker_folder: /opt`: path to the Docker folder on the target
`base_docker_folder: docker`: name of the Docker folder

License
-------

BSD

