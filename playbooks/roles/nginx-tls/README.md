Role Name
=========

This role ensures that the Nginx certificate directory exists and generates a self-signed certificate and key.

Requirements
------------

Any prerequisites not covered by Ansible or the role should be mentioned here. For example, if the role uses the EC2 module, you may want to mention that the boto package is required.

Role Variables
--------------

`base_docker_folder: docker`
`dst_docker_folder: /opt`

`tls_common_name: "{{ ansible_host | default(ansible_default_ipv4.address) }}"`: the common name identifying the primary target for the TLS certificate.
`tls_san: "IP:{{ ansible_host | default(ansible_default_ipv4.address) }}"`: the Subject Alternative Name (SAN), which identifies the IP address covered by the TLS certificate.

> The role checks an existing certificate against `tls_common_name`/`tls_san` and regenerates it when the identity changes (for example, when switching from a domain to the machine IP). No manual certificate deletion is needed.
> When the certificate changes, a handler reloads nginx so the new certificate is served immediately.

> The same variables with a domain name:
> `tls_common_name: "domain.fr"`
> `tls_san: "DNS:domain.fr"`


License
-------

BSD

