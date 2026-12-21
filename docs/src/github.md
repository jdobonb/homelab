<!--| 
    | SPDX-FileCopyrightText: Jorge Dobón Blanco <jorge@dobon.dev>
    | SPDX-License-Identifier: CC-BY-NC-SA-4.0
    |-->

# GitHub

This page documents every non-declarative configuration done over the GitHub Web UI,
most of them for the desire of security.
In the [Diátaxis] technical writing spectrum chart, this document is considered a [how-to guide].

_Please be aware that, like most big tech, GitHub changes its dashboard UI quite a lot.
These steps must be taken as an orientation._

Every list of steps starts at the `Settings` page of the [repository's GitHub page][gh-repo].

## Default branch protection

To protect the default branch from undesired changes a ruleset must be created:
1. Go to `Code, planning and automation` > `Rulesets` > `Rulesets`.
2. Click the `New ruleset` dropdown button and then the `New branch ruleset` button.

And then applied the following configurations:
- Set the text `Only allow pull requests to modify the default branch` as `Ruleset Name`.
- Set the `Enforcement status` as `Active`.
- At the `Target branches` section, click the `Add target` dropdown button and then the `Include default branch` button.
- At the `Peer review` section, enable `Require a pull request before merging`.
- At the `Automated verification` section, do the following:
  1. Enable `Require status checks to pass`.
  2. Open the `Show additional settings` menu.
  3. Enable `Require branches to be up to date before merging`
  4. At `Required status checks`, click the `Add checks` dropdown button and search fo the `lint` GitHub Action check.
- At the `Security & Quality` section:
  - Enable `Require code scanning results`.
  - Enable `Require code quality results`.
- At `Commit metadata`, enable `Require signed commits`.

## Advanced Security

At `Security and quality` > `Advanced Security` there a few configurations
to avoid deploying outdated tools and leak secrets, set them to the following:

- Enable `Private vulnerability reporting`.
- At the `Dependency Scanning` section, enable `Dependency graph` and set `Automatic dependency submission` to `Enabled`.
- At the `Dependabot` section:
   - Enable `Dependabot alerts`
   - Enable `Malware alerts`
   - Enable `Dependabot security updates`
   - Enable `Grouped security updates`
- At `Code Security` > `Tools`:
  1. Click the `Set up` dropdown button.
  2. Choose the `Default` preset.
  3. At the summary pop-up, click `Enable CodeQL` button.
- Enable `Secret Protection` and below it `Push protection`.

## Miscellaneous Changes

- Go to `General` > `Features` and disable `Projects`.
- At the `Code, planning, and automation` > `Pages` section:
  1. Set the `Custom domain` entry to `docs.107214.xyz`.
  2. Enable `Enforce HTTPS` (a little wait may be required as certificates are emit).

[Diátaxis]: https://diataxis.fr
[how-to guide]: https://diataxis.fr/how-to-guides

[gh-repo]: https://github.com/jdobonb/homelab
