#!/usr/bin/env make

# SPDX-FileCopyrightText: Jorge Dobón Blanco <jorge@dobon.dev>
# SPDX-License-Identifier: EUPL-1.2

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
	# Licenses.
	reuse lint

	# Shell scripting.
	shfmt --diff .
	sh ./scripts/shellcheck.sh

.PHONY: fix
fix:
	# Licenses.
	reuse download --all

	# Shell scripting.
	shfmt --write .

.PHONY: lock
lock:
	gh actions-lock

.PHONY: gitignore
gitignore:
	sh ./scripts/gitignore.sh

DNS_CONTROL_FLAGS = --config entrypoint.js --creds "!creds.sh"

.PHONY: domains
domains-apply:
	cd domains && dnscontrol push $(DNS_CONTROL_FLAGS)

.PHONY: domains
domains-preview:
	cd domains && dnscontrol preview $(DNS_CONTROL_FLAGS)

.PHONY: docs
docs:
	mdbook build docs

.PHONY: ping
ping:
	echo TODO