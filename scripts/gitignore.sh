#!/usr/bin/env sh

# SPDX-FileCopyrightText: Jorge Dobón Blanco <jorge@dobon.dev>
# SPDX-License-Identifier: EUPL-1.2
#
# Generate a global `.gitignore` file merging all the files inside the `gitignore.d`
# directory.

set -x

{
  printf "# >>> MACHINE GENERATED FILE, DO NOT EDIT!\n"
  printf "# >>> Created by running \`make gitignore\` at the repository root.\n\n"
} > .gitignore

find ./gitignore.d -name "*.gitignore" | while IFS= read -r SCRIPT_PATH; do
  cat "$SCRIPT_PATH" >> .gitignore
done
