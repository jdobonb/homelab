// SPDX-FileCopyrightText: Jorge Dobón Blanco <jorge@dobon.dev>
// SPDX-License-Identifier: EUPL-1.2

/**
 * @file Zone configuration for the `107214.xyz` domain.
 */

/**
 * Special TTL value that signals Cloudflare to use its internal _default_ value.
 *
 * @type {number}
 * @private
 */
var _CLOUDFLARE_DEFAULT_TTL = 1

/**
 * Creates the DNS records required to properly point a public (reachable from WAN)
 * web service to the `man-mon-01` node.
 *
 * @param { string | null } name The relative label for the record. Use `@` for the domain apex.
 *
 * @return DomainModifier[] The DNS records for the web service.
 * @private
 */
function _public_web_service(name) {
    return WEB_BUILDER(name, MAD_MON_01_WAN_IPV4, MAD_MON_01_WAN_IPV6);
}

D("107214.xyz", REGISTRAR("none"), SERVICE("cloudflare"),
    DefaultTTL(_CLOUDFLARE_DEFAULT_TTL),

    CAA_MODIFIER,
    ACME_IGNORE_MODIFIER,

    _public_web_service("@"),
    _public_web_service("status"),
    _public_web_service("notify"),

    CNAME("docs", "jdobonb.github.io."),
);
