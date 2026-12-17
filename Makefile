TF_DIRS := modules/dns-zone modules/static-site modules/rds-postgres examples/personal-site
ANSIBLE_DIR := homelab/ansible

.PHONY: fmt fmt-check validate ansible-check check

fmt:
	terraform fmt -recursive

fmt-check:
	terraform fmt -check -recursive

validate:
	@for d in $(TF_DIRS); do \
		echo "==> $$d"; \
		(cd $$d && terraform init -backend=false -input=false >/dev/null && terraform validate) || exit 1; \
	done

ansible-check:
	cd $(ANSIBLE_DIR) && ansible-playbook --syntax-check -i inventory.example.ini site.yml

check: fmt-check validate ansible-check
