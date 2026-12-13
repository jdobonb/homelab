// SPDX-FileCopyrightText: Jorge Dobón Blanco <jorge@dobon.dev>
// SPDX-License-Identifier: EUPL-1.2

/**
 * @file Helper modifiers for the ACME protocol.
 *
 * @see https://en.wikipedia.org/wiki/Automatic_Certificate_Management_Environment
 * @see https://www.rfc-editor.org/rfc/rfc8555.html
 */

/**
 * Set of modifiers that will signal DNSControl to ignore ACME dynamic DNS records.
 * @type DomainModifier[]
 */
var ACME_IGNORE_MODIFIER = [
    IGNORE("_acme-challenge", "TXT"),
    IGNORE("_acme-challenge.**", "TXT")
];