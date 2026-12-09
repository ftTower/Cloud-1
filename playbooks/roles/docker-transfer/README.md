Role Name
=========

This role transfer a docker folder and resolve a .env.j2 from an ansible vault

Requirements
------------

it need an ansible vault to complete the .env file

Role Variables
--------------

`base_docker_folder: docker` : name of the docker folder to transfer
`src_docker_folder: "{{ playbook_dir }}/../{{ base_docker_folder }}"` : where to find it by the playbook
`dst_docker_folder: /opt` : where to transfer in the target

License
-------

BSD

Author Information
------------------

An optional section for the role authors to include contact information, or a website (HTML is not allowed).
