<!--| 
    | SPDX-FileCopyrightText: Jorge Dobón Blanco <jorge@dobon.dev>
    | SPDX-License-Identifier: CC-BY-NC-SA-4.0
    |-->

# Sovereignty

This document explains the criteria used add or not a technology or service to the project.
In the [Diátaxis] technical writing spectrum chart,
this document is considered an [explanation].

There is a personal preference to use Europe-based tools instead of the ones from the USA,
e.g., using OpenSUSE MicroOS, managed by SUSE Corp., instead of Fedora, backed by RedHat/IBM.

## Monitoring nodes

The biggest exception to this rule are the monitoring nodes (`mon`).
Given that their purpose is to notify and manage downtimes when the main infrastructure is down,
they must have an alternative stack of technologies to avoid a _domino effect_.

Given this, these nodes are hosted on American cloud providers,
at this moment, at the _Oracle Cloud Infrastructure_ (OCI) in its free tier.

In this table is exemplified these tech stack differences:

| Technology   | Manager/worker `mgr`/`wkr`                   | Monitoring `mon` alternative |
|--------------|----------------------------------------------|------------------------------|
| OS           | OpenSUSE MicroOS (with auto-updated enabled) | Oracle Autonomous Linux      |
| HTTP gateway | Traefik                                      | Caddy                        |
| VPN          | Wireguard                                    | Managed Tailscaled           |

## Avoid Getting Locked Out of the Homelab

This repository relies on the services provided by GitHub. Even though there are
excellent _selfhostable_ alternatives, the project configurations and web documentation
are keep on a managed external platform to avoid a circular dependency.

This decision has been done for the scenario of a critical configuration error
taking a big chunk of the infrastructure down, making a GitOps fix deploy impossible.

[Diátaxis]: https://diataxis.fr
[explanation]: https://diataxis.fr/explanation