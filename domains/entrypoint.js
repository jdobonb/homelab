// SPDX-FileCopyrightText: Jorge Dobón Blanco <jorge@dobon.dev>
// SPDX-License-Identifier: EUPL-1.2

/**
 * @file DNSControl DNS managing tool entrypoint.
 * @see https://dnscontrol.org
 */

/**
 * Alias of DNSControl `require` directive.
 *
 * @description
 * The `require` DNSControl directive has nothing to do with Node's `require`
 * import mechanism or CommonJS modules; it works in a similar manner to C/C++ `#include` macro,
 * blindly including all definitions of the given file to the global scope.
 *
 * This alias avoid useless warnings of linters and IDEs that expects Node's behavior.
 *
 * @see https://docs.dnscontrol.org/language-reference/top-level-functions/require
 */
var include = require

/**
 * Alias of DNSControl `require_glob` directive.
 *
 * @description
 * Exists for consistency with {@linkcode include}.
 *
 * @see https://docs.dnscontrol.org/language-reference/top-level-functions/require_glob
 */
var include_glob = require_glob

include("ips.js");

include_glob("macros");
include_glob("modifiers");
include_glob("zones");
