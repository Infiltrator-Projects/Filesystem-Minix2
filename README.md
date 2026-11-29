# Filesystem-Minix2

MINIX filesystem version 2 — independent native InfiltratorOS Common V2 provider.

## 1. Purpose and format scope

Version 2 uses 64-byte inodes and wider zone pointers, with 14- or 30-byte filename profiles identified by magic 0x2468 or 0x2478. Both name lengths remain modes of this provider. Preserve bitmap allocation, native timestamps and indirect zone mapping.

**Status: repository established; independent implementation pending.** The project has been separated architecturally from the [existing combined source repository](https://github.com/Infiltrator-Projects/Filesystem-Minix3). Its functionality and historical qualification are not automatically inherited by this repository. No local runtime, formatter, installable package or verified release is claimed.

## 2. Implementation and integration contract

The target is a native shared object exporting the canonical `infiltrator_filesystem_api_v2` through [Common V2](https://github.com/Infiltrator-Projects/Libraries). The proposed provider identity is `minix2`; the compiled descriptor, package and consumer integration must agree before publication. Implement all applicable native namespace, data, metadata, allocation, formatting, checking, recovery and relocation operations through the canonical interface, with a freestanding read profile for BOOT. Unsupported native operations must be reported explicitly. Format recognition must not claim another provider's independently assigned format. Use bounded partition-relative host I/O; no Common V1, kernel VFS/FUSE, external formatter, worker protocol, fabricated allocation or success fallback.

## 3. Source provenance and completion

The extraction starting point is [Minix3: module/minix_common.c](https://github.com/Infiltrator-Projects/Filesystem-Minix3/blob/a27d967bb05010071b53593293582d4ed3de345f/module/minix_common.c). Preserve applicable inherited licences and notices; new project-authored code is GPL-3.0-or-later. Extract only the assigned format and retain its native variants. Validate against original-format references and independent media; record implementation completion separately from qualification. A historical combined-provider release is not a release of this provider.

## 4. Build and release policy

The intended release is a portable amd64 DEB and CPU-native source-first RUN; GitHub supplies the automatic source archive. Installation paths, technical documentation and build commands must be documented from the actual implementation once present. No package or BOOT support is currently asserted.

## Technical reference

[Native format layout and extraction reference](docs/Minix2-TECHNICAL-REFERENCE.md) — field offsets, allocation and mapping semantics, identification requirements and explicit qualification boundaries.
