# Public detection-rule registries: license survey

This page surveys the public detection-rule registries considered as sources for Synthaea's
detection content, records each one's license as fetched from its repository, and states whether
its content can be redistributed in this Apache-2.0 repository. It exists so that the licensing
decision behind each import is written down where the content lives, not re-derived each time.

## Why it is built this way

This repository is public and Apache-2.0. Third-party rules enter it only when their license
**clearly permits redistribution and modification** in that context: the compatible set is
**DRL 1.1, MIT, BSD, CC0, Apache-2.0 and public domain**. Anything non-commercial (CC-BY-NC),
source-available (Elastic License 2.0) or copyleft (GPL) is excluded, because redistributing it
here would either breach its terms or force terms on this repository that Apache-2.0 does not
carry. When a repository's license is ambiguous or mixed, the rule is treated as non-importable
until the specific rule's license is confirmed. Licenses below were read from each repository's
own `LICENSE` file; they are summarised, not reproduced, and the repository's own text governs.

## Survey

| Registry | Content | License (as published) | Approx. size | Usable here? |
| --- | --- | --- | --- | --- |
| [SigmaHQ/sigma](https://github.com/SigmaHQ/sigma) | Sigma | **DRL 1.1** (rules); spec is public domain | ~3,000 rules | **Yes** — primary source. Permissive; retain author, link, license. |
| [Neo23x0/signature-base](https://github.com/Neo23x0/signature-base) | YARA + some Sigma | **DRL 1.1** repo-wide today; per-rule `license =` meta present; historically mixed (older copies/forks carried CC-BY-NC) | ~1,000s YARA | **Per-rule only** — check each rule's `license` meta and the `vendor/` tree; do not bulk-import. |
| [elastic/protections-artifacts](https://github.com/elastic/protections-artifacts) | YARA + behavior | **Elastic License 2.0** (source-available) | ~1,000s | **No** — not OSI/Apache-compatible; redistribution restricted. Do not import. |
| [reversinglabs/reversinglabs-yara-rules](https://github.com/reversinglabs/reversinglabs-yara-rules) | YARA | **MIT** | ~100s | **Yes** (YARA) — MIT is compatible; retain copyright + MIT text. |
| [Yara-Rules/rules](https://github.com/Yara-Rules/rules) | YARA | **GPL-2.0** | ~100s | **No** — copyleft, one-way incompatible with redistribution in an Apache-2.0 repo. |
| [YARAHQ/yara-forge](https://github.com/YARAHQ/yara-forge) | YARA (aggregated) | **GPL-3.0** on the packaged distribution; per-rule upstream licenses vary | large, aggregated | **No** at the package level — the aggregate is GPL-3.0. Individual upstream rules may be reusable only if traced to their own compatible license. |
| [chronicle/detection-rules](https://github.com/chronicle/detection-rules) | YARA-L (Chronicle) | **Apache-2.0** | ~100s | License-compatible, but **wrong engine** — YARA-L, not Sigma/YARA. Not directly loadable. Track for reference. |
| [elastic/detection-rules](https://github.com/elastic/detection-rules) | EQL / KQL (TOML) | **Elastic License 2.0** for the detection rules | ~1,000s | **No** — restricted license and not Sigma. Do not import. |

Not detection-rule registries, noted to avoid confusion:

- **redcanaryco/atomic-red-team** (MIT) is adversary-emulation *tests*, not detection rules;
  useful to drive detections in the [scenarios](https://github.com/synthaea-lab/scenarios)
  repository, not to import as content.
- The **Sigma specification** and the Sigma logo are public domain (separate from the DRL-1.1
  rule content).

## Decision

- **SigmaHQ/sigma (DRL 1.1)** is the primary source for Sigma imports. See
  [`THIRD_PARTY.md`](../THIRD_PARTY.md) for the attribution ledger and the adaptation rules.
- **reversinglabs/reversinglabs-yara-rules (MIT)** is the preferred source for any future YARA
  import; attribution would be recorded the same way.
- **signature-base** may be used only after a per-rule license check, because its history is
  mixed; prefer SigmaHQ for the same technique when one exists.
- **Elastic (both repos), Yara-Rules, yara-forge** are excluded on license grounds and must not
  be imported; they stay in this table so the exclusion is not re-litigated.
