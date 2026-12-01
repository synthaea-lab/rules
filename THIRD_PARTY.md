# Third-party detection content

This repository is licensed under Apache 2.0 (see [LICENSE](LICENSE) and [NOTICE](NOTICE)).
Most of its content is written by the project's contributors. Some Sigma rules are **adapted
from third-party rule sets** whose license permits redistribution and modification.

## Why it is built this way

The agent's Sigma engine reads a documented subset of a standard Sigma rule
([`docs/sigma-rules.md`](docs/sigma-rules.md)): `title`, `description`, `tags`, `level`,
`falsepositives` and `detection`. It ignores `id`, `author` and `references`, and it does not
populate the PE version fields (`OriginalFileName`, `Company`, ...) at evaluation time. A rule
taken from upstream is therefore **rewritten into the house format** rather than vendored
verbatim: the `OriginalFileName` selectors are dropped (they never match on the running agent),
tactic tags are normalised to the repository's convention, a `synthaea.coverage.*` tag is added,
the description is rewritten to state the boundary, and a `<rule>.samples.json` is written so the
content suite can prove the rule. Because the upstream `author`/`id`/`references` fields are not
carried in the rule file, attribution is preserved **here** instead, as the licenses require.

The [Detection Rule License (DRL) 1.1](https://github.com/SigmaHQ/Detection-Rule-License) is
permissive and compatible with redistribution in an Apache-2.0 repository: it allows use, copy,
modification and redistribution, and asks only that the author, a link to the source, and the
license be retained where practicable. This file retains all three. The adapted rules remain
available under DRL 1.1 from their upstream source; the adaptations in this repository are
contributed under the repository's Apache-2.0 license (inbound = outbound).

Only licenses that clearly permit redistribution in an Apache-2.0 repository are accepted for
import: **DRL 1.1, MIT, BSD, CC0, Apache-2.0 and public domain**. Non-commercial (CC-BY-NC),
source-available (Elastic License 2.0) and copyleft (GPL) content is **not** imported; see the
registry survey in [`docs/third-party-registries.md`](docs/third-party-registries.md).

## Imported rules

All rules below are adapted from **[SigmaHQ/sigma](https://github.com/SigmaHQ/sigma)**, under the
**Detection Rule License (DRL) 1.1**. Each row gives the file in this repository, the upstream
rule file and its Sigma `id`, and the upstream author(s). The source link for every rule is
`https://github.com/SigmaHQ/sigma/blob/master/<upstream file>`.

| This repository | Upstream file (`rules/.../`) | Upstream `id` | Upstream author(s) |
| --- | --- | --- | --- |
| `sigma/windows/shadow_copies_deletion.yml` | `windows/process_creation/proc_creation_win_susp_shadow_copies_deletion.yml` | `c947b146-0abc-4c87-9c64-b17e9d7274a2` | Florian Roth (Nextron Systems), Michael Haag, Teymur Kheirkhabarov, Daniil Yugoslavskiy, oscd.community, Andreas Hunkeler (@Karneades) |
| `sigma/windows/eventlog_cleared.yml` | `windows/process_creation/proc_creation_win_susp_eventlog_clear.yml` | `cc36992a-4671-4f21-a91d-6c2b72a2edf5` | Ecco, Daniil Yugoslavskiy, oscd.community, D3F7A5105, Swachchhanda Shrawan Poudel (Nextron Systems) |
| `sigma/windows/certutil_download.yml` | `windows/process_creation/proc_creation_win_certutil_download.yml` | `19b08b1c-861d-4e75-a1ef-ea0c1baf202b` | Florian Roth (Nextron Systems), Jonhnathan Ribeiro, oscd.community, Nasreddine Bencherchali (Nextron Systems) |
| `sigma/windows/nltest_domain_trust_discovery.yml` | `windows/process_creation/proc_creation_win_nltest_recon.yml` | `5cc90652-4cbd-4241-aa3b-4b462fa5a248` | Craig Young, oscd.community, Georg Lauenstein |
| `sigma/windows/mshta_remote_payload.yml` | `windows/process_creation/proc_creation_win_mshta_http.yml` | `b98d0db6-511d-45de-ad02-e82a98729620` | Nasreddine Bencherchali (Nextron Systems) |
| `sigma/windows/regsvr32_remote_share.yml` | `windows/process_creation/proc_creation_win_regsvr32_remote_share.yml` | `88a87a10-384b-4ad7-8871-2f9bf9259ce5` | Nasreddine Bencherchali (Nextron Systems) |
| `sigma/linux/firewall_flush.yml` | `linux/process_creation/proc_creation_lnx_iptables_flush_ufw.yml` | `3be619f4-d9ec-4ea8-a173-18fdd01996ab` | Joseliyo Sanchez (@Joseliyo_Jstnk) |
| `sigma/linux/history_file_deleted.yml` | `linux/process_creation/proc_creation_lnx_susp_history_delete.yml` | `1182f3b3-e716-4efa-99ab-d2685d04360f` | Florian Roth (Nextron Systems) |
| `sigma/linux/shell_pipe_to_shell.yml` | `linux/process_creation/proc_creation_lnx_susp_pipe_shell.yml` | `880973f3-9708-491c-a77b-2a35a1921158` | Florian Roth (Nextron Systems) |
| `sigma/linux/touch_timestomp_service.yml` | `linux/process_creation/proc_creation_lnx_touch_susp.yml` | `31545105-3444-4584-bebf-c466353230d2` | Joseliyo Sanchez (@Joseliyo_Jstnk) |

When adding or removing an imported rule, update this table in the same pull request.
