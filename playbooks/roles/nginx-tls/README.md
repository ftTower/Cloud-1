Role Name
=========

This role ensure that a Nginx certificate directory exist and generate a self signed certificate with a key

Requirements
------------

Any pre-requisites that may not be covered by Ansible itself or the role should be mentioned here. For instance, if the role uses the EC2 module, it may be a good idea to mention in this section that the boto package is required.

Role Variables
--------------

base_docker_folder: docker
dst_docker_folder: /opt

`tls_common_name: "{{ ansible_host | default(ansible_default_ipv4.address) }}"` : a common name for to identify the main target for certificate tls/ssl.
`tls_san: "IP:{{ ansible_host | default(ansible_default_ipv4.address) }}"` :  (Subject Alternative Name) identify all other assets authorized to use the tls certificate.

> Same vars with a domain name
>tls_common_name: "domain.fr"
>tls_san: "DNS:domain.fr"


License
-------

BSD

Author Information
------------------

An optional section for the role authors to include contact information, or a website (HTML is not allowed).
