#!/usr/bin/env sh

# SPDX-FileCopyrightText: Jorge Dobón Blanco <jorge@dobon.dev>
# SPDX-License-Identifier: EUPL-1.2
#
# Lint the Shell scripts inside the current working directory.

set -x

find . -name "*.sh" | while IFS= read -r SCRIPT_PATH; do
	shellcheck "$SCRIPT_PATH"
	shellcheck --format quiet "$SCRIPT_PATH" || exit 1
done
