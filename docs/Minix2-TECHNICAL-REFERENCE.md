# MINIX filesystem version 2: technical reference

## 1. Scope and source evidence

This is the assigned MINIX V2 format, not V1 or V3. The older combined implementation is the provenance baseline for the now-extracted standalone native engine. Its historical qualification does not establish standalone qualification; consult the repository README and exact-source CI. The following layout describes the conventional little-endian, 1024-byte block, zero log-zone-shift profile from the inherited technical reference. Other geometry and byte orders require native evidence.

## 2. Superblock and allocation

Read the superblock at partition byte 1024. Recognise 0x2468 (14-byte name), 0x2478 (30-byte name). The name lengths are format modes, not distinct providers. The V3 magic is at a different offset and must not be accepted.

| Offset | Field |
|---:|---|
| 0 | 16-bit inode count |
| 2 | Legacy 16-bit zone count field; use the V2 32-bit zone count |
| 4 | 16-bit inode-map block count |
| 6 | 16-bit zone-map block count |
| 8 | 16-bit first data zone |
| 10 | 16-bit log-zone size |
| 12 | 32-bit maximum file bytes |
| 16 | 16-bit magic |
| 18 | 16-bit state
| 20 | 32-bit V2 zone count | |

Block 0 is boot storage; block 1 includes the superblock; block 2 begins the inode bitmap, followed by the zone bitmap, then inode table. Inode bit n represents inode n. Zone bit z−firstdatazone+1 represents zone z. Bit zero is reserved in each bitmap. A set bit denotes allocation; byte index = floor(bit/8), mask = 1 << (bit mod 8). Validate map capacity, table span, zone limits, reserved bits and padding. For first data zone 50, zone 100 is bit 51, byte 6, bit 3.

## 3. Native inode and namespace

Root inode is 1. Inode n begins at (2 + imap_blocks + zmap_blocks) × 1024 + (n−1) × 64 bytes.

The 64-byte inode contains mode at 0, link count at 2, UID at 4, GID at 6, 32-bit size at 8, access/modification/change times at 12/16/20 and ten 32-bit zone pointers starting at 24. A special device can encode its identity in a zone field instead of an ordinary data address. Validate allocation and native mode.

Directory entries are 16 or 32 bytes, according to magic: 16-bit inode number followed by 14 or 30 name bytes. Inode zero marks an unused slot. Full-width names need no terminator. Verify directory alignment, dot/dot-dot and inode bounds; hard links share one inode and storage. Native names and metadata must not be silently widened to V3.

## 4. Direct and indirect mapping

Seven direct pointers are followed by single and double indirect roots, then triple indirect. Each ordinary indirect block contains 256 32-bit pointers at 1024-byte block size. Logical blocks 0–6 are direct, 7–262 singly indirect; 263 starts double indirection. The native size and address limits both constrain mapping. Zero pointers represent native holes in supported profiles. Validate the address, allocation, expected level, cycles and file size before reading. Nonzero zone shifts require the correct zone-to-block translation.

## 5. Formatting, mutation and recovery

Create the correct superblock, reserved bitmap entries, inode table, root inode and dot records. Do not initialise a V3 inode or directory representation. Allocate and initialise before publishing references; clear references before releasing blocks. State bits 1 and 2 represent valid and error states in the legacy header. This is not a native metadata journal: interrupted writes may leak or damage allocation and namespace. Repair must reconstruct independently validated ownership and links; never guess at crosslinks or cycles.

The standalone engine must advertise only applicable native Common V2 operations. Hosted and freestanding builds use the same engine through partition-relative host I/O. No V1 ABI, kernel filesystem or external formatter may act as the production backend.

## 6. Qualification

Exercise both native magic/name modes, direct/indirect boundaries, reserved-map bits, sparse data, special nodes, hard links, truncation and native errors. Compare original-format images and independent tools as test oracles; preserve exact source and test revisions. Historical combined-provider evidence is not standalone release qualification.

## References

- [Pinned combined provider](https://github.com/Infiltrator-Projects/Filesystem-Minix3/blob/a27d967bb05010071b53593293582d4ed3de345f/module/minix_common.c)
- [Inherited technical reference](https://github.com/Infiltrator-Projects/Filesystem-Minix3/blob/a27d967bb05010071b53593293582d4ed3de345f/docs/Minix-TECHNICAL-REFERENCE.md)
- [Linux v6.12 Minix definitions](https://github.com/torvalds/linux/blob/v6.12/include/uapi/linux/minix_fs.h) and [algorithms](https://github.com/torvalds/linux/tree/v6.12/fs/minix)
- [Common V2 ABI](https://github.com/Infiltrator-Projects/Libraries/blob/main/docs/FILESYSTEM_COMMON_ABI_V2.md)
