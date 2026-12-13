#!/usr/bin/env make

# Enable strict POSIX compliance mode.
.POSIX:

# Remove the legacy suffix rules used for source file compilation.
.SUFFIXES:

.PHONY: default
default: help

.PHONY: help
help:
	@echo TODO

.PHONY: lint
lint:
	# Shell scripting.
	shfmt --diff .
	sh ./scripts/shellcheck.sh

.PHONY: fix
fix:
	# Licenses
	reuse lint

	# Shell scripting.
	shfmt --write .

.PHONY: gitignore
gitignore:
	sh ./scripts/gitignore.sh

.PHONY: domains
domains:
	dnscontrol push --config ./domains/entrypoint.js --creds ./domains/creds.json

.PHONY: ping
ping:
	echo TODO