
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

#!=========================================================================

#*=========================================================================

PLAYBOOK_DIR := ./playbooks
LOCAL_INVENTORY := ./inventories/local/hosts.ini

test: up
	ansible-playbook -i $(LOCAL_INVENTORY) $(PLAYBOOK_DIR)/docker.yml


#*=========================================================================

# DOCKER_FILE_PATH:=./dock/

# all: start

# #* ================ START/STOP =======================

# start:
# 	docker compose -p web -f ${DOCKER_FILE_PATH}/docker-compose.yaml up -d  

# stop:
# 	docker compose -p web -f ${DOCKER_FILE_PATH}/docker-compose.yaml down 

# #& ================ INSPECTION =======================

# inspect:
# 	@docker volume ls
# 	@docker ps -a

# #! ================ NETTOYAGE =======================

# volume_prune:
# 	docker volume prune --all

# clean:
# 	docker compose -p web -f ${DOCKER_FILE_PATH}/docker-compose.yaml down -v 
