// SPDX-FileCopyrightText: Jorge Dobón Blanco <jorge@dobon.dev>
// SPDX-License-Identifier: EUPL-1.2

/**
 * @file Helper macros for web-related services.
 */

/**
 * Creates the DNS records required to properly point to a web service.
 *
 * @description
 * The following records will be created:
 *
 * - One {@linkcode A} record (if a IPv4 is provided).
 * - One {@linkcode AAAA} record (if a IPv6 is provided).
 * - Ond one {@linkcode HTTPS} record that will announce HTTP/2 and HTTP/3 support,
 *   give IP hints and set a placeholder ECH value.
 *
 * Either a IPv4 or IPv6 must be provided.
 *
 * @param { string } name The relative label for the record. Use `@` for the domain apex.
 * @param { string | null } ipv4 Optional IPv4 of the service.
 * @param { string | null } ipv6 Optional IPv6 of the service.
 *
 * @return DomainModifier[] The DNS records for the web service.
 */
function WEB_BUILDER(name, ipv4, ipv6) {
    if (ipv4 === null && ipv6 === null) {
        PANIC("At least either IPv4 or IPv6 must be provided to build the web service '" + name + "'");
    }

    var modifiers = [];
    var https_params = "alpn=h3,h2 ech=IGNORE"

    if (ipv4 !== null) {
        modifiers.push(A(name, ipv4));
        https_params += " ipv4hint=" + ipv4;
    }

    if (ipv6 !== null) {
        modifiers.push(AAAA(name, ipv6));
        https_params += " ipv6hint=" + ipv6;
    }

    modifiers.push(HTTPS(name, 1, ".", https_params));
    return modifiers;
}