Role Name
=========

This role completes the first-run WordPress setup and makes sure the site's home and site URL match the configured public URL.
Role Variables

Requirements
------------

The Docker Compose project must already be copied to the target and running. The Compose project must include the `wordpress` service and the `wpcli` service under the `tools` profile.

The following variables must be present in the Ansible Vault:

`VAULT_WP_PASSWORD`: WordPress administrator password
`VAULT_WP_ADMINMAIL`: WordPress administrator email address

Dependencies
------------

`dst_docker_folder: /opt`: parent directory of the Docker project on the target
`base_docker_folder: docker`: Docker project directory name
`site_url: "https://{{ ansible_host | default(ansible_default_ipv4.address) }}"`: site's URL; can be overridden in `group_vars` for each environment
`wp_title: "Cloud-1"`: WordPress site title
`wp_admin_user: "tauer"`: WordPress administrator username
`wp_admin_password: "{{ VAULT_WP_PASSWORD }}"`: WordPress administrator password from Ansible Vault
`wp_admin_email: "{{ VAULT_WP_ADMINMAIL }}"`: WordPress administrator email from Ansible Vault

License
-------

BSD

Author Information
------------------

An optional section for the role authors to include contact information, or a website (HTML is not allowed).