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

## IOC feeds

The indicators in [`ioc/`](ioc/) are written by the project's contributors, with one third-party
item: [`ioc/eicar.txt`](ioc/eicar.txt) lists the SHA-256 of the **EICAR Standard Anti-Virus Test
File** (the [European Institute for Computer Antivirus Research](https://www.eicar.org/download-anti-malware-testfile/)).
The test file is published for free distribution so that anti-malware detection can be exercised
with a universally safe sample, and a cryptographic hash of a public file is a fact, not a
copyrightable work. It is included so operators can verify the executed-image-hash path.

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
| `sigma/linux/apt_hook_shell.yml` | `linux/process_creation/proc_creation_lnx_apt_shell_execution.yml` | `bb382fd5-b454-47ea-a264-1828e4c766d6` | Nasreddine Bencherchali (Nextron Systems) |
| `sigma/linux/awk_shell_escape.yml` | `linux/process_creation/proc_creation_lnx_awk_shell_spawn.yml` | `8c1a5675-cb85-452f-a298-b01b22a51856` | Li Ling, Andy Parkidomo, Robert Rakowski, Blake Hartstein (Bloomberg L.P.) |
| `sigma/linux/capsh_shell.yml` | `linux/process_creation/proc_creation_lnx_capsh_shell_invocation.yml` | `db1ac3be-f606-4e3a-89e0-9607cbe6b98a` | Li Ling, Andy Parkidomo, Robert Rakowski, Blake Hartstein (Bloomberg L.P.) |
| `sigma/linux/env_shell.yml` | `linux/process_creation/proc_creation_lnx_env_shell_invocation.yml` | `bed978f8-7f3a-432b-82c5-9286a9b3031a` | Li Ling, Andy Parkidomo, Robert Rakowski, Blake Hartstein (Bloomberg L.P.) |
| `sigma/linux/find_exec_shell.yml` | `linux/process_creation/proc_creation_lnx_find_shell_execution.yml` | `6adfbf8f-52be-4444-9bac-81b539624146` | Li Ling, Andy Parkidomo, Robert Rakowski, Blake Hartstein (Bloomberg L.P.) |
| `sigma/linux/flock_shell.yml` | `linux/process_creation/proc_creation_lnx_flock_shell_execution.yml` | `4b09c71e-4269-4111-9cdd-107d8867f0cc` | Li Ling, Andy Parkidomo, Robert Rakowski, Blake Hartstein (Bloomberg L.P.) |
| `sigma/linux/gcc_wrapper_shell.yml` | `linux/process_creation/proc_creation_lnx_gcc_shell_execution.yml` | `9b5de532-a757-4d70-946c-1f3e44f48b4d` | Li Ling, Andy Parkidomo, Robert Rakowski, Blake Hartstein (Bloomberg L.P.) |
| `sigma/linux/nice_shell.yml` | `linux/process_creation/proc_creation_lnx_nice_shell_execution.yml` | `093d68c7-762a-42f4-9f46-95e79142571a` | Li Ling, Andy Parkidomo, Robert Rakowski, Blake Hartstein (Bloomberg L.P.) |
| `sigma/linux/rsync_remote_shell_option.yml` | `linux/process_creation/proc_creation_lnx_rsync_shell_execution.yml` | `e2326866-609f-4015-aea9-7ec634e8aa04` | Li Ling, Andy Parkidomo, Robert Rakowski, Blake Hartstein (Bloomberg L.P.), Florian Roth |
| `sigma/linux/rsync_spawned_shell.yml` | `linux/process_creation/proc_creation_lnx_rsync_shell_spawn.yml` | `297241f3-8108-4b3a-8c15-2dda9f844594` | Florian Roth |
| `sigma/linux/ssh_command_shell.yml` | `linux/process_creation/proc_creation_lnx_ssh_shell_execution.yml` | `8737b7f6-8df3-4bb7-b1da-06019b99b687` | Li Ling, Andy Parkidomo, Robert Rakowski, Blake Hartstein (Bloomberg L.P.) |
| `sigma/linux/vim_shell_escape.yml` | `linux/process_creation/proc_creation_lnx_vim_shell_execution.yml` | `7ab8f73a-fcff-428b-84aa-6a5ff7877dea` | Nasreddine Bencherchali (Nextron Systems), Luc Génaux |
| `sigma/linux/audit_rules_deleted.yml` | `linux/process_creation/proc_creation_lnx_auditctl_clear_rules.yml` | `bed26dea-4525-47f4-b24a-76e30e44ffb0` | Mohamed LAKRI |
| `sigma/linux/syslog_cleared.yml` | `linux/process_creation/proc_creation_lnx_clear_syslog.yml` | `3fcc9b35-39e4-44c0-a2ad-9e82b6902b31` | Max Altgelt (Nextron Systems), Roberto Rodriguez (Cyb3rWard0g), OTR (Open Threat Research), MSTIC |
| `sigma/linux/chattr_immutable_removed.yml` | `linux/process_creation/proc_creation_lnx_chattr_immutable_removal.yml` | `34979410-e4b5-4e5d-8cfb-389fdff05c12` | Nasreddine Bencherchali (Nextron Systems) |
| `sigma/linux/ufw_disabled.yml` | `linux/process_creation/proc_creation_lnx_disable_ufw.yml` | `84c9e83c-599a-458a-a0cb-0ecce44e807a` | Joseliyo Sanchez, @Joseliyo_Jstnk |
| `sigma/linux/security_tools_disabled.yml` | `linux/process_creation/proc_creation_lnx_security_tools_disabling.yml` | `e3a8a052-111f-4606-9aee-f28ebeb76776` | Ömer Günal, Alejandro Ortuno, oscd.community |
| `sigma/linux/kaspersky_stopped.yml` | `linux/process_creation/proc_creation_lnx_av_kaspersky_av_disabled.yml` | `36388120-b3f1-4ce9-b50b-280d9a7f4c04` | Milad Cheraghi |
| `sigma/linux/sleep_targets_masked.yml` | `linux/process_creation/proc_creation_lnx_systemctl_mask_power_settings.yml` | `c172b7b5-f3a1-4af2-90b7-822c63df86cb` | Milad Cheraghi, Nasreddine Bencherchali |
| `sigma/linux/proc_mounted_hidepid.yml` | `linux/process_creation/proc_creation_lnx_mount_hidepid.yml` | `ec52985a-d024-41e3-8ff6-14169039a0b3` | Joseliyo Sanchez, @Joseliyo_Jstnk |
| `sigma/linux/crypto_miner_arguments.yml` | `linux/process_creation/proc_creation_lnx_crypto_mining.yml` | `9069ea3c-b213-4c52-be13-86506a227ab1` | Florian Roth (Nextron Systems) |
| `sigma/linux/offensive_tool_executed.yml` | `linux/process_creation/proc_creation_lnx_susp_hktl_execution.yml` | `a015e032-146d-4717-8944-7a1884122111` | Nasreddine Bencherchali (Nextron Systems), Georg Lauenstein (sure[secure]) |
| `sigma/linux/user_added_to_root_group.yml` | `linux/process_creation/proc_creation_lnx_usermod_susp_group.yml` | `6a50f16c-3b7b-42d1-b081-0fdd3ba70a73` | TuanLe (GTSC) |
| `sigma/linux/bpftrace_unsafe.yml` | `linux/process_creation/proc_creation_lnx_bpftrace_unsafe_option_usage.yml` | `f8341cb2-ee25-43fa-a975-d8a5a9714b39` | Andreas Hunkeler (@Karneades) |
| `sigma/linux/base64_shebang_in_cli.yml` | `linux/process_creation/proc_creation_lnx_base64_shebang_cli.yml` | `fe2f9663-41cb-47e2-b954-8a228f3b9dff` | Nasreddine Bencherchali (Nextron Systems) |
| `sigma/linux/download_to_tmp_and_run.yml` | `linux/process_creation/proc_creation_lnx_curl_wget_exec_tmp.yml` | `a2d9e2f3-0f43-4c7a-bcd9-9acfc0d723aa` | Aayush Gupta |
| `sigma/linux/gobrat_payload_discovery.yml` | `linux/process_creation/proc_creation_lnx_malware_gobrat_grep_payload_discovery.yml` | `e34cfa0c-0a50-4210-9cb3-5632d08eb041` | Joseliyo Sanchez, @Joseliyo_Jstnk |
| `sigma/linux/nohup_from_tmp.yml` | `linux/process_creation/proc_creation_lnx_nohup_susp_execution.yml` | `457df417-8b9d-4912-85f3-9dbda39c3645` | Joseliyo Sanchez, @Joseliyo_Jstnk |
| `sigma/linux/trufflehog_scan.yml` | `linux/process_creation/proc_creation_lnx_pua_trufflehog.yml` | `d7a650c4-226c-451e-948f-cc490db506aa` | Swachchhanda Shrawan Poudel (Nextron Systems) |
| `sigma/linux/python_base64_one_liner.yml` | `linux/process_creation/proc_creation_lnx_python_base64_encoded_execution.yml` | `55e862a8-dd9c-4651-807a-f21fcad56716` | Hugh Ryan (HueCodes), Swachchhanda Shrawan Poudel (Nextron Systems) |
| `sigma/linux/python_pty_spawn.yml` | `linux/process_creation/proc_creation_lnx_python_pty_spawn.yml` | `c4042d54-110d-45dd-a0e1-05c47822c937` | Nextron Systems |
| `sigma/linux/python_os_system_shell.yml` | `linux/process_creation/proc_creation_lnx_python_shell_os_system.yml` | `2d2f44ff-4611-4778-a8fc-323a0e9850cc` | Li Ling, Andy Parkidomo, Robert Rakowski, Blake Hartstein (Bloomberg L.P.) |
| `sigma/linux/ssm_agent_reregistered.yml` | `linux/process_creation/proc_creation_lnx_ssm_agent_abuse.yml` | `f9b3edc5-3322-4fc7-8aa3-245d646cc4b7` | Muhammad Faisal |
| `sigma/linux/exploit_repo_cloned.yml` | `linux/process_creation/proc_creation_lnx_susp_git_clone.yml` | `cfec9d29-64ec-4a0f-9ffe-0fdb856d5446` | Nasreddine Bencherchali (Nextron Systems) |
| `sigma/linux/shell_history_read.yml` | `linux/process_creation/proc_creation_lnx_susp_history_recon.yml` | `d7821ff1-4527-4e33-9f84-d0d57fa2fb66` | Florian Roth (Nextron Systems) |
| `sigma/linux/java_spawned_shell_or_downloader.yml` | `linux/process_creation/proc_creation_lnx_susp_java_children.yml` | `d292e0af-9a18-420c-9525-ec0ac3936892` | Nasreddine Bencherchali (Nextron Systems) |
| `sigma/linux/suid_or_htpasswd_search.yml` | `linux/process_creation/proc_creation_lnx_susp_recon_indicators.yml` | `0cf7a157-8879-41a2-8f55-388dd23746b7` | Florian Roth (Nextron Systems) |
| `sigma/linux/node_spawned_credential_scanner.yml` | `linux/process_creation/proc_creation_lnx_susp_script_interpretor_spawn_credential_scanner.yml` | `f0025a69-e1b7-4dda-a53c-db21fa2d4071` | Swachchhanda Shrawan Poudel (Nextron Systems) |
| `sigma/linux/triple_cross_tc_install.yml` | `linux/process_creation/proc_creation_lnx_triple_cross_rootkit_install.yml` | `22236d75-d5a0-4287-bf06-c93b1770860f` | Nasreddine Bencherchali (Nextron Systems) |
| `sigma/linux/triple_cross_execve_hijack.yml` | `linux/process_creation/proc_creation_lnx_triple_cross_rootkit_execve_hijack.yml` | `0326c3c8-7803-4a0f-8c5c-368f747f7c3e` | Nasreddine Bencherchali (Nextron Systems) |
| `sigma/linux/webshell_child_recon.yml` | `linux/process_creation/proc_creation_lnx_webshell_detection.yml` | `818f7b24-0fba-4c49-a073-8b755573b9c7` | Florian Roth (Nextron Systems), Nasreddine Bencherchali (Nextron Systems) |
| `sigma/linux/celery_worker_shell.yml` | `linux/process_creation/proc_creation_lnx_celery_worker_shell_spawn.yml` | `904f6442-3b57-4b3f-987c-1559f58ce8d8` | Jennifer Batina |
| `sigma/linux/git_pager_shell.yml` | `linux/process_creation/proc_creation_lnx_git_shell_execution.yml` | `47b3bbd4-1bf7-48cc-84ab-995362aaa75a` | Li Ling, Andy Parkidomo, Robert Rakowski, Blake Hartstein (Bloomberg L.P.) |
| `sigma/linux/interactive_bash_child.yml` | `linux/process_creation/proc_creation_lnx_susp_interactive_bash.yml` | `ea3ecad2-db86-4a89-ad0b-132a10d2db55` | Florian Roth (Nextron Systems) |
| `sigma/linux/chmod_sensitive_dirs.yml` | `linux/process_creation/proc_creation_lnx_chmod_targeting_sensitive_directories.yml` | `6419afd1-3742-47a5-a7e6-b50386cd15f8` | Christopher Peacock @SecurePeacock, SCYTHE @scythe_io |
| `sigma/linux/local_account_discovery.yml` | `linux/process_creation/proc_creation_lnx_local_account.yml` | `b45e3d6f-42c6-47d8-a478-df6bd6cf534c` | Alejandro Ortuno, oscd.community, CheraghiMilad |
| `sigma/linux/capabilities_discovery.yml` | `linux/process_creation/proc_creation_lnx_capa_discovery.yml` | `d8d97d51-122d-4cdd-9e2f-01b4b4933530` | Nasreddine Bencherchali (Nextron Systems) |
| `sigma/linux/xclip_clipboard_collection.yml` | `linux/process_creation/proc_creation_lnx_clipboard_collection.yml` | `ec127035-a636-4b9a-8555-0efd4e59f316` | Pawel Mazur, Roberto Rodriguez (Cyb3rWard0g), OTR (Open Threat Research), MSTIC |
| `sigma/linux/crontab_enumeration.yml` | `linux/process_creation/proc_creation_lnx_crontab_enumeration.yml` | `403ed92c-b7ec-4edd-9947-5b535ee12d46` | Joseliyo Sanchez, @Joseliyo_Jstnk |
| `sigma/linux/dd_zero_overwrite.yml` | `linux/process_creation/proc_creation_lnx_dd_file_overwrite.yml` | `2953194b-e33c-4859-b9e8-05948c167447` | Roberto Rodriguez (Cyb3rWard0g), OTR (Open Threat Research), MSTIC |
| `sigma/linux/grep_os_arch_discovery.yml` | `linux/process_creation/proc_creation_lnx_grep_os_arch_discovery.yml` | `d27ab432-2199-483f-a297-03633c05bae6` | Joseliyo Sanchez, @Joseliyo_Jstnk |
| `sigma/linux/local_groups_discovery.yml` | `linux/process_creation/proc_creation_lnx_local_groups.yml` | `676381a6-15ca-4d73-a9c8-6a22e970b90d` | Ömer Günal, Alejandro Ortuno, oscd.community |
| `sigma/linux/remote_system_discovery.yml` | `linux/process_creation/proc_creation_lnx_remote_system_discovery.yml` | `11063ec2-de63-4153-935e-b1a8b9e616f1` | Alejandro Ortuno, oscd.community |
| `sigma/linux/security_software_discovery.yml` | `linux/process_creation/proc_creation_lnx_security_software_discovery.yml` | `c9d8b7fd-78e4-44fe-88f6-599135d46d60` | Daniil Yugoslavskiy, oscd.community |
| `sigma/linux/chown_root_setuid.yml` | `linux/process_creation/proc_creation_lnx_setgid_setuid.yml` | `c21c4eaa-ba2e-419a-92b2-8371703cbe21` | Ömer Günal |
| `sigma/linux/container_residence_discovery.yml` | `linux/process_creation/proc_creation_lnx_susp_container_residence_discovery.yml` | `746c86fb-ccda-4816-8997-01386263acc4` | Seth Hanford |
| `sigma/linux/dockerenv_discovery.yml` | `linux/process_creation/proc_creation_lnx_susp_dockerenv_recon.yml` | `11701de9-d5a5-44aa-8238-84252f131895` | Seth Hanford |
| `sigma/linux/teamviewer_incoming_session.yml` | `linux/process_creation/proc_creation_lnx_remote_access_tools_teamviewer_incoming_connection.yml` | `1f6b8cd4-3e60-47cc-b282-5aa1cbc9182d` | Josh Nickels, Qi Nan |

When adding or removing an imported rule, update this table in the same pull request.
