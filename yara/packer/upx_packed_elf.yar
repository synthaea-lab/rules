// An ELF executable packed with UPX: the packer's l_info header, magic "UPX!", sits right after
// the program headers (byte 236 on an x86_64 binary packed by UPX 4.2.4, debian12, 2026-12-07).
// The UPX tool itself carries the same magic and the packer's info string far inside its data,
// so the magic is required in the first KiB, never the info string alone. A packer whose magic
// was overwritten evades this rule; that is a known limit, not a near miss.
rule upx_packed_elf {
    meta:
        description = "ELF executable packed with UPX (UPX! header in the first KiB)"
        technique = "T1027.002"
        severity = "medium"
        falsepositives = "a legitimately UPX-packed tool, as some statically linked Go or embedded binaries are shipped"
    strings:
        $magic = "UPX!"
    condition:
        uint32(0) == 0x464C457F and $magic in (0..1024)
}
