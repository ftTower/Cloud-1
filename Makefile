
#!==== VAGRANT ============================================================

VAGRANT_DIR := .

up:
	VAGRANT_CWD=$(VAGRANT_DIR) vagrant up

ssh:
	VAGRANT_CWD=$(VAGRANT_DIR) vagrant ssh

halt:
	VAGRANT_CWD=$(VAGRANT_DIR) vagrant halt

destroy:
	VAGRANT_CWD=$(VAGRANT_DIR) vagrant destroy -f

#*==== ANSIBLE ============================================================

PLAYBOOK_DIR := ./playbooks

LOCAL_INVENTORY := ./inventories/local/hosts.ini
AWS_INVENTORY := ./inventories/aws/hosts.ini

requirements:
	ansible-galaxy collection install -r requirement.yml

aws-ping:
	ansible all -m ping -i $(AWS_INVENTORY)

aws-deploy: requirements
	ansible-playbook -i $(AWS_INVENTORY) $(PLAYBOOK_DIR)/deploy_all.yml --ask-vault-pass

vagrant-deploy: requirements up
	ansible-playbook -i $(LOCAL_INVENTORY) $(PLAYBOOK_DIR)/deploy_all.yml --ask-vault-pass

#*=========================================================================

.PHONY: requirements
