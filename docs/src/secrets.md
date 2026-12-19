<!--| 
    | SPDX-FileCopyrightText: Jorge Dobón Blanco <jorge@dobon.dev>
    | SPDX-License-Identifier: CC-BY-NC-SA-4.0
    |-->

# Secrets

This page explains how to set up the secrets used by this project.
In the [Diátaxis] technical writing spectrum chart,
this document is considered a [how-to guide].

## Cloudflare API tokens for DNSControl

For DNSControl to modify records in a domain whose DNS is hosted by Cloudflare,
a specially crafted _API token_ must be used,
these are steps that should be taken to generate it:

_Please be aware that, like most big tech, Cloudflare changes its dashboard UI quite a lot.
These steps must be taken as an orientation._

1. Enter the [Cloudflare Dashboard].
2. Go to `Settings` > `API credentials` > `API tokens` and click the `Create token` button.
3. Give the token a name you like and enable the [permissions recommended by the DNSControl documentation][dnscontrol-cloudflare].
4. Click the `Continue to summary` and copy the generated token.
5. Enter the [repository's GitHub page][gh-repo].
6. Go to `Settings` > `Security and quality` > `Secrets and variables` > `Actions` and click the `New repository secret` button.
7. Give the new secret the name `CLOUDFLARE_API_TOKEN` and the previously generated token as value.

## Ntfy.sh Topic Names

The Ntfy.sh notification broker presents two ways to be used:
(a) keep the topic's name secret and have no user/password auth or ACLs (b)
use user/password auth with ACLs.

For simplicity the former is used,
topic names are generated with the following pattern `<Human readable name>-<Random UUID>`,
e.g., `my-awesome-service-73e8b9e1-2b12-46cb-95f6-6ffd280fe628`.

The following lines explains the use of every channel and where its name should be
added as a secret:

### `domains-<UUID>`

This topic is used by the DNSControl CI/CD job to notify domain DNS records changes,
to add it to GitHub Actions do the following:

1. Enter the [repository's GitHub page][gh-repo].
2. Go to `Settings` > `Security and quality` > `Secrets and variables` > `Actions` and click the `New repository secret` button.
3. Give the new secret the name `DNS_CONTROL_NTFY_SH_TOPIC_NAME` and the topic's name as value.

[Diátaxis]: https://diataxis.fr
[how-to guide]: https://diataxis.fr/how-to-guides

[Cloudflare Dashboard]: https://dash.cloudflare.com
[dnscontrol-cloudflare]: https://docs.dnscontrol.org/provider/cloudflareapi#api-tokens-recommended

[gh-repo]: https://github.com/jdobonb/homelab