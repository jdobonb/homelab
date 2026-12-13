#!/usr/bin/env sh

# SPDX-FileCopyrightText: Jorge Dobón Blanco <jorge@dobon.dev>
# SPDX-License-Identifier: EUPL-1.2
#
# This script writes to the standard output a valid |creds.json| file for DNSControl,
# its output will include secret values that must not be shared or commited.
#
# == Usage
# This script is expected to be used with the command running capabilities of the DNSControl cli,
# set the credentials flag to something like |--creds "!creds.sh"|.
#
# == Secrets source
# Secret values are extracted from the following environment variables:
# - |CLOUDFLARE_API_TOKEN|: A Cloudflare API token valid for DNSControl,
#                           see <https://docs.homelab.dobon.dev/secrets#cloudflare-api-tokens-for-dnscontrol>.
# - |DNS_CONTROL_NTFY_SH_TOPIC_NAME|: The ntfy.sh topic to send notifications when changes are applied,
#                                     see <https://docs.homelab.dobon.dev/secrets#ntfy-sh-topic-names>

set -x

envsubst <<EOF
{
  "cloudflare": {
    "TYPE": "CLOUDFLAREAPI",
    "accountid": "ab8777b1ea57602e20dbe9fa7eb4fd99",
    "apitoken": "${CLOUDFLARE_API_TOKEN}"
  },

  "notifications": {
    "notify_on_push": "true",
    "notify_on_preview": "false",

    "shoutrrr_url": "ntfy://notify.107214.xyz/${DNS_CONTROL_NTFY_SH_TOPIC_NAME}?priority=max&tags=warning&title=DNS%20Corrections%20Applied"
  }
}
EOF
