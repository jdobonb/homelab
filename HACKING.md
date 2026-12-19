---
SPDX-FileCopyrightText: Jorge Dobón Blanco <jorge@dobon.dev>
SPDX-License-Identifier: CC-BY-NC-SA-4.0
---

# Hacking

This document _only_ explains how to work with this repository and its organization.
_Please note that this file is only about the repository and its codebase,
not the project overall, read the paragraph below._

The [project's online documentation][homelab-docs], whose local copy is available
at the `//docs` directory, documents the imperative bits of the network
and the design choices that have been taken for the whole project.

## Prerequisites

The following tools must be installed in the host system to interact with
the different modules of the repository.

**Required for all workflows**, the following [POSIX] compliant tools must be available:
- A [`sh`] shell, e.g., ash, Dash, GNU Bash, Zsh, etc.
- A [`make`] command runner, e.g, GNU Make, BSD Make, Microsoft NMAKE or _Apple/Xcode Make_.
- And the commands:
  - [`cat`].
  - [`echo`].
  - [`find`].

For **linting and fixing** the codebase, the system must have available:
- The [REUSE] license tracking tool.
- The [shfmt] shell script formatting tool.
- The [shellcheck] shell script linting tool.

[DNSControl] must be available to **manage DNS records**.

To locally interact with the documentation at `//docs` [mdBook] is required.

The [GitHub CLI] and the [official action lock extension][gh-action-lock].
must be installed to manage [GitHub Actions][gh-actions].

## Usage

The most common operations to do are available as `make` targets,
run `make help` at the repository root to learn more.

Usually you will work in a loop of editing changes, running `make fix`
and finally running a module specific target.

## File Hierarchy

There are only a few top-level directories to take care of, here each one of them
is explained:

| Directory       | Explanation                                                                                     |
|-----------------|-------------------------------------------------------------------------------------------------|
| `//.github`     | [GitHub] specific files, e.g., [Actions][gh-actions].                                           |
| `//deployment`  | [Ansible] deployment configuration files.                                                       |
| `//docs`        | The documentation of the project, written in [mdBook]                                           |
| `//domains`     | Declarative DNS configuration with [DNSControl].                                                |
| `//gitignore.d` | Files to be merge in the global `//.gitignore` file when running `make gitignore`.              |
| `//LICENSES`    | A local copy of every licence legal text used in the project, automatically managed by [REUSE]. |
| `//scripts`     | Non-module specific auxiliary scripts for the codebase.                                         |

[homelab-docs]: https://docs.homelab.dobon.dev

[POSIX]: https://pubs.opengroup.org/onlinepubs/9799919799

[`sh`]: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/sh.html
[`make`]: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/make.html

[`cat`]: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/cat.html
[`echo`]: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/echo.html
[`find`]: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/find.html

[REUSE]: https://reuse.software
[shfmt]: https://github.com/patrickvane/shfmt
[shellcheck]: https://www.shellcheck.net

[Ansible]: https://ansible.com
[DNSControl]: https://dnscontrol.org
[mdBook]: https://rust-lang.github.io/mdBook/index.html

[GitHub]: https://github.com
[gh-actions]: https://github.com/features/actions
[GitHub CLI]: https://cli.github.com
[gh-action-lock]: https://github.com/github/gh-actions-lock
