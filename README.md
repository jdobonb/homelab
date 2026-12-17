---
SPDX-FileCopyrightText: Jorge Dobón Blanco <jorge@dobon.dev>
SPDX-License-Identifier: CC-BY-NC-SA-4.0
---

# Jorge Dobón Blanco's HomeLab

Configurations and automations for my personal [home server].

Check [//HACKING.md](./HACKING.md) for information about usage and to learn more about the hierarchy
and organization of the repository. _Please note that this file is only
about the repository and its codebase, not the project overall, read the paragraph below._

The [project's online documentation][homelab-docs], whose local copy is available
at the `//docs` directory, documents the imperative bits of the network
and the design choices that have been taken for the whole project.

## AI Disclosure

No Generative Artificial Intelligence (_GenAI_) or Large Language Models (_LLMs_)
tools have been used for writing the code or documentation of this project.

The overall philosophy to follow is the one described in the
[Technical Review RFD 801 by Oxide Computer][oxide-rfd-801], which can be summed up as:

- Always be rigorous.
- Lower the complexity when reasonable.
- Strive for comprehensibility.
- Never use LLM generated-output at _personal writing_ (that is, expected to be writen by a human),
 e.g., documentation, comments, etc.

As December 12 of 2026 the following models/platforms have been used for naming suggestions,
research and explanations, always asking and checking the original sources when possible:

- _Mistral Vibe_.
- _Claude Sonnet 5.5_.
- _Google Gemini 4 Hydrogen_.

## Copyright

The copyright information of every file in the repository is tracked with [SPDX]
identifiers, _adjacent_ LICENSE files or automatically as instructed by the `REUSE.toml` file,
this project follows the [REUSE Specification - Version 3.3][REUSE-3.3].

Except the projects vendored inside the `//vendor` directory, which retain their original terms,
every file of the repository will be under the terms of one of the following licenses:
- The [_European Public License 1.2_][EUPL-1.2].
- The [_Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International_ license][CC-BY-NC-SA-4.0].
- The [_Creative Commons Public Domain Zero 1.0 Universal_ license][CC0-1.0].

A local copy of the legal texts is available inside the `//LICENSES` directory.

[homelab-docs]: https://docs.homelab.dobon.dev

[home server]: https://en.wikipedia.org/wiki/Home_server

[oxide-rfd-801]: https://rfd.shared.oxide.computer/rfd/0801

[SPDX]: https://en.wikipedia.org/wiki/Software_Package_Data_Exchange
[REUSE-3.3]: https://reuse.software/spec-3.3/

[EUPL-1.2]: https://interoperable-europe.ec.europa.eu/collection/eupl/eupl-text-eupl-12
[CC-BY-NC-SA-4.0]: https://creativecommons.org/licenses/by-nc-sa/4.0
[CC0-1.0]: https://creativecommons.org/publicdomain/zero/1.0