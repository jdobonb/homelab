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

DNS_CONTROL_FLAGS = --config ./domains/config.js --creds ./domains/creds.dec.json

.PHONY: domains
domains:
	dnscontrol preview $(DNS_CONTROL_FLAGS)

	@echo "@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@"
	@echo "@  WARNING: This is a potentially destructive action  @"
	@echo "@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@"
	@echo
	@read -p "Press enter to continue or abort with Ctrl-C: "

	dnscontrol push $(DNS_CONTROL_FLAGS)

.PHONY: ping
ping:
	echo TODO