#  ______   ______ _____ _____ __  __ ____
# / ___\ \ / / ___|_   _| ____|  \/  |  _ \
# \___ \\ V /\___ \ | | |  _| | |\/| | | | |
#  ___) || |  ___) || | | |___| |  | | |_| |
# |____/ |_| |____/ |_| |_____|_|  |_|____/

SYSTEMD_ENABLE     := greetd.service
SYSTEMD_ENABLE_NOW := docker.service scx_loader.service
SYSTEMD_TMPFILES   := /etc/tmpfiles.d/transparent_hugepage.conf

.PHONY: install
install: systemd-install

.PHONY: systemd-install
systemd-install: systemd-install-tmpfiles systemd-enable-services
	@echo "systemd install done"

.PHONY: systemd-install-tmpfiles
systemd-install-tmpfiles: $(SYSTEMD_TMPFILES)
	@echo "systemd install tmpfiles"
	@systemd-tmpfiles --create

.PHONY: systemd-enable-services
systemd-enable-services:
	@echo "systemd enable services"
	@systemctl enable $(SYSTEMD_ENABLE)
	@systemctl enable --now $(SYSTEMD_ENABLE_NOW)

/etc/tmpfiles.d/%: etc/tmpfiles.d/%
	@cp -v $< $@
