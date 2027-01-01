# Filesystem-Minix2

## Offline engineering handbook

The [MINIX version 2 handbook](docs/Minix.pdf) explores **Wider inodes and three indirect levels**. Its 37 pages include a worked image, annotated source, field tables, I/O traces, recovery exercises and a linked index.

The lab pins the provider source at [11279483fc37](https://github.com/Infiltrator-Projects/Filesystem-Minix2/tree/11279483fc37dad6f5dc844adb61d615ac4212e7). It exercises the stated geometry. The project’s qualification limits still apply.

Save the original PDF and extract the attached `workshop.zip`. With the Linux development tools listed in the lab, run these commands from the checkout root using a fresh study directory.

```sh
mkdir study
pdfdetach -save 1 -o study/workshop.zip docs/Minix.pdf
cd study
unzip -q workshop.zip
sh run.sh
python3 construct.py empty
python3 construct.py example
cmp example.img specimen.img
```

The Python constructors use the recorded sector placements for this example. The separate compiled exercise calculates the layout through the formatter. Both work on new regular files without network access. See `START.txt` and `ORIGIN` in the attachment for prerequisites and source revisions.

## Mandatory original operating-system compatibility

**Modern implementation; original filesystem behaviour; complete native compatibility.** This is a binding engineering requirement for this provider, not a claim that qualification is already complete.

- The authoritative target is the original on-disk format and the original operating system(s) for each supported historical version and variant. Use original specifications, manuals, reference implementations and observed original-system behaviour; a modern driver or utility is an independent oracle, not a substitute for the original system.
- Media created or modified by the Common V2 provider must be recognised and usable by the original system, and original-system media must be usable by the provider. Verify bidirectional creation, reading, writing, modification, remounting and native checking/repair wherever applicable. For non-file formats, apply the equivalent native lifecycle and semantics.
- Preserve native signatures, structures, allocation rules, metadata, names, limits, feature flags, ordering, recovery semantics and variant boundaries. Implement every applicable original feature; do not invent unsupported features or silently substitute another format. Default to the original-compatible profile; later legitimate native variants must be explicitly selected where necessary.
- Better algorithms, caching, memory management, indexing, allocation and defragmentation are encouraged only when their externally observable behaviour and resulting media remain fully compatible. No private on-disk journals, reserved-field markers, proprietary extensions or modernised format semantics. Do not consume reserved space contrary to original rules.
- The production implementation remains the canonical Common V2 shared object; no kernel VFS/FUSE, external formatter or alternate production engine may substitute for it. External implementations may be used as independent test oracles only.
- Qualification must include original-system interoperability on genuine hardware or an authentic original OS running in emulation/virtualisation, including both media origins, native limits and variants, and applicable native recovery/maintenance. Record OS/version, geometry, exact source revision, operations, evidence and limitations. Modern-tool exchange, internal tests, packaging, and publication are separate evidence; none alone establishes original-system parity. Never weaken tests or report unsupported operations as successful.
- Treat any discovered incompatibility as a defect, even after a stable release. Keep implementation completion, original-system interoperability and release status distinct; explicitly record unverified scope and do not claim full compatibility before it is demonstrated.


MINIX filesystem version 2 — independent native InfiltratorOS Common V2 provider.

## 1. Purpose and format scope

Version 2 uses 64-byte inodes and wider zone pointers, with 14- or 30-byte filename profiles identified by magic 0x2468 or 0x2478. Both name lengths remain modes of this provider. Preserve bitmap allocation, native timestamps and indirect zone mapping.

**Status: native implementation extracted — exact-revision qualification pending.** Production identity `minix2` accepts only V2 signatures; `MINIX2.so` is a single standalone Common V2 module used by Boot and the operating system. The native engine, staged namespace/data operations, handles, metadata, bitmap allocation, conservative repair and relocation are inherited as locally owned source from the pinned combined implementation. Selectors 0, 2 and 5 retain the original 14-byte name limit. Explicit selector 30 creates the Linux extension with 30-byte names and superblock magic 0x2478. The Common V2 formatter lists both layouts. Probing identifies version 2 and mounting reports the name limit.

## 2. Implementation and integration contract

The target is a native shared object exporting the canonical `infiltrator_filesystem_api_v2` through [Common V2](https://github.com/Infiltrator-Projects/Libraries). The provider identity is `minix2`; installed SO is `/System/Libraries/Filesystems/Minix 2.so` and the manual is `/System/Resources/Manuals/Filesystems/Minix 2.pdf`. Implement all applicable native namespace, data, metadata, allocation, formatting, checking, recovery and relocation operations through the canonical interface, with a freestanding read profile for BOOT. Unsupported native operations must be reported explicitly. Format recognition must not claim another provider's independently assigned format. Use bounded partition-relative host I/O; no Common V1, kernel VFS/FUSE, external formatter, worker protocol, fabricated allocation or success fallback.

## 3. Source provenance and completion

The extraction starting point is [Minix3: module/minix_common.c](https://github.com/Infiltrator-Projects/Filesystem-Minix3/blob/a27d967bb05010071b53593293582d4ed3de345f/module/minix_common.c). Preserve applicable inherited licences and notices; new project-authored code is GPL-3.0-or-later. Extract only the assigned format and retain its native variants. Validate against original-format references and independent media; record implementation completion separately from qualification. A historical combined-provider release is not a release of this provider.

## 4. Build and release policy

The intended release is a portable amd64 DEB and CPU-native source-first RUN; GitHub supplies the automatic source archive. Installation paths, technical documentation and build commands must be documented from the actual implementation once present. Exact-revision package and BOOT qualification are separate from implementation; no release is asserted by this record.

## Technical reference

[Native format layout and extraction reference](docs/Minix2-TECHNICAL-REFERENCE.md) — field offsets, allocation and mapping semantics, identification requirements and explicit qualification boundaries.

The copied historical manual is retained for original-format context; the local Minix2 technical reference defines the current independent provider scope. Extraction source: `a50b9f45a5f879ab5e9d1256ede46d4d3ed1f3c2` in Filesystem-Minix3, with locally owned source transferred through the independently scoped Minix1 extraction `7a102c4ba0c9eb503c88c4e13f8ceb70c2d6655e`.
