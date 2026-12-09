Role Name
=========

This role transfers a Docker folder and renders `.env.j2` using values from an Ansible Vault.

Requirements
------------

An Ansible Vault is required to populate the `.env` file.

Role Variables
--------------

`base_docker_folder: docker`: name of the Docker folder to transfer
`src_docker_folder: "{{ playbook_dir }}/../{{ base_docker_folder }}"`: path to the folder on the Ansible controller
`dst_docker_folder: /opt`: destination path on the target host

License
-------

BSD

