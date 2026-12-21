#  ____  _   _ ____   ___
# / ___|| | | |  _ \ / _ \
# \___ \| | | | | | | | | |
#  ___) | |_| | |_| | |_| |
# |____/ \___/|____/ \___/

SUDO_SUDOERS := /etc/sudoers.d/wheel

.PHONY: install
install: sudo-install-config

.PHONY: sudo-install-config
sudo-install-config: $(SUDO_SUDOERS)

/etc/sudoers.d/%: etc/sudoers.d/%
	@install -vC $< $@
