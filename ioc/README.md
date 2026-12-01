# IOC feeds

Lists of atomic indicators — SHA-256 file hashes, IP addresses and domains — matched on the
endpoint by the agent's
[`intel` engine](https://github.com/synthaea-lab/agent/blob/main/docs/detection/ioc.md). Each
`<feed>.txt` is one feed, the file stem being its name; the name travels in every detection, so a
finding says which feed listed the indicator.

| Line | Meaning |
| --- | --- |
| `# text` | comment, ignored (so are blank lines) |
| `sha256:<64 hex>` | an executed image with this hash → **High** |
| `ip:<address>` | a connection to this address → **Medium** |
| `domain:<name>` | a DNS query for this name or any name beneath it → **Medium** |

An IOC match is **reported, never acted on**: it does not kill or quarantine. An indicator says a
thing is known bad, not which tactic it served, so a finding carries the label `IOC`, not an
ATT&CK technique.

## What ships here

- [`lab.txt`](lab.txt) — non-routable indicators (RFC 5737 / RFC 2606) that Synthaea's own benign
  attack scenarios connect to, so the live path is proven in the lab without touching a real host.
- [`eicar.txt`](eicar.txt) — the public, universally recognised EICAR test-file hash, so the
  executed-image-hash path can be exercised with a sample that is safe on any machine.

## Adding a feed

Keep the file within the grammar above, give it a name of lowercase letters, digits, `.`, `_` or
`-`, and list no duplicate indicators and no [public suffix](https://publicsuffix.org/) as a
domain (`co.uk` is a suffix, `evil.co.uk` is an indicator). The content suites check all of this:
the engine's own loader in the agent (`crates/intel/tests/content.rs`) and the public-suffix half
in the server (`tests/unit/ioc-content.test.ts`).

Bulk, fast-moving threat-intelligence feeds belong in the signed content-delivery pipeline, not in
git: a blocklist committed here is a point-in-time copy that rots. This directory is for the
small, durable, lab-proven set. See
[Repository layout and delivery](../docs/layout-and-delivery.md#ioc-feeds) for the full reference
and the import-licence policy in
[THIRD_PARTY.md](../THIRD_PARTY.md).
