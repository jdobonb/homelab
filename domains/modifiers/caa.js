// SPDX-FileCopyrightText: Jorge Dobón Blanco <jorge@dobon.dev>
// SPDX-License-Identifier: EUPL-1.2

/**
 * @file Helper modifiers for CAA hardening.
 */

/**
 * Strict CAA policy that will only authorize _Let's Encrypt_ to issue certs,
 * defining a contact email for reports.
 *
 * @description
 * _Let's Encrypt_ will be the only CA allowed for normal certificates,
 * wildcard and S/MIME certs are disallowed for any CA.
 *
 * @type {DomainModifier}
 *
 * @see https://en.wikipedia.org/wiki/DNS_Certification_Authority_Authorization
 * @see https://www.rfc-editor.org/rfc/rfc8659.html
 * @see https://letsencrypt.org
 */
var CAA_MODIFIER = CAA_BUILDER({
    label: "@",

    iodef: "mailto:cca@dobon.dev",
    iodef_critical: true,

    issue: [
      "letsencrypt.org",
    ],
    issue_critical: true,

    issuewild: "none",
    issuewild_critical: true,

    issuemail: "none",
    issuemail_critical: true,
})