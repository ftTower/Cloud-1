Role Name
=========

This role generate the phpMyAdmin htpasswd entry and install the phpMyAdmin htpasswd file

Requirements
------------

Those variables are needed in your ansible vault : 

`VAULT_PMA_SALT: ""`
`VAULT_WP_PASSWORD: ""`
`VAULT_PMA_USER: ""`

Role Variables
--------------

`dst_docker_folder: /opt` : where the docker folder is on the target
`base_docker_folder: docker` : name of the docker folder

License
-------

BSD

Author Information
------------------

An optional section for the role authors to include contact information, or a website (HTML is not allowed).
