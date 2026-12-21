#!/usr/bin/env make

# SPDX-FileCopyrightText: Jorge Dobón Blanco <jorge@dobon.dev>
# SPDX-License-Identifier: EUPL-1.2

# Enable strict POSIX compliance mode.
.POSIX:

# Remove the legacy suffix rules used for source file compilation.
.SUFFIXES:

DNS_CONTROL_FLAGS_COMMON = --config entrypoint.js
DNS_CONTROL_FLAGS_CREDS = --creds "!creds.sh"

.PHONY: default
default: help

.PHONY: help
help:
	@echo "Usage: make [target]..."
	@echo
	@echo "Targets:"
	@echo
	@echo "  lint               Lint for errors and warnings."
	@echo "  fix                Try to fix errors and warnings."
	@echo
	@echo "  gitignore          Generate the global .gitignore file."
	@echo "  lock               Relock all dependencies."
	@echo
	@echo "  domains-apply      Apply DNS record changes."
	@echo "  domains-preview    Preview DNS record changes."
	@echo
	@echo "  docs-build         Build the documentation site."
	@echo "  docs-serve         Locally serve the documentation site."
	@echo
	@echo "  help               Show this help message."

.PHONY: lint
lint: docs # We lint the docs by building them.
	# Licenses.
	reuse lint

	# Shell scripting.
	shfmt --diff .
	sh ./scripts/shellcheck.sh

	# Domains.
	cd domains && dnscontrol check $(DNS_CONTROL_FLAGS_COMMON)

	# Configuration
	yamllint .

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

.PHONY: domains
domains-apply:
	cd domains && dnscontrol push $(DNS_CONTROL_FLAGS_COMMON) $(DNS_CONTROL_FLAGS_CREDS)

.PHONY: domains
domains-preview:
	cd domains && dnscontrol preview $(DNS_CONTROL_FLAGS_COMMON) $(DNS_CONTROL_FLAGS_CREDS)

.PHONY: docs-build
docs-build:
	mdbook build docs

.PHONY: docs-serve
docs-serve:
	mdbook serve docs
