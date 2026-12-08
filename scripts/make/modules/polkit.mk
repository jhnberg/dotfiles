FILES ?=
FILES += /etc/polkit-1/rules.d/89-scx-loader.rules

.PHONY: install
install: polkit-install-config

.PHONY: polkit-install-config
polkit-install-config: $(FILES)

/etc/polkit-1/rules.d/%.rules: etc/polkit-1/rules.d/%.rules
	@cp -v $< $@
