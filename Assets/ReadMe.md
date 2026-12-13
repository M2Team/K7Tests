# NanaZip Test Suite (K7Tests) Binary Assets

## 7-Zip

7-Zip is a file archiver with a high compression ratio.

Read https://www.7-zip.org for more information.

We use 7-Zip command line binaries of various versions and architectures.

### Contents used in NanaZip Test Suite (K7Tests)

- 7za920.exe from 7za.exe in https://www.7-zip.org/a/7za920.zip
- 7za1604x64.exe from x64/7za.exe in https://www.7-zip.org/a/7z1604-extra.7z
- 7za1900x64.exe from x64/7za.exe in https://www.7-zip.org/a/7z1900-extra.7z
- 7za2301x64.exe from x64/7za.exe in https://www.7-zip.org/a/7z2301-extra.7z
- 7za2501x64.exe from x64/7za.exe in https://www.7-zip.org/a/7z2501-extra.7z
- 7za2603x64.exe from x64/7za.exe in https://github.com/ip7z/7zip/releases/download/26.03/7z2603-extra.7z

## NanaZip

We provide special builds of NanaZip with ASAN enabled for validation purposes:

- NanaZip\6.0.1691.0_Binaries_ASAN_x64\NanaZip.Universal.Console.exe

## Fuzzing

Set of fuzzing corpora and dictionaries for NanaZip-specific formats, prepared
by Jaroslav Lobačevski.

For use with special fuzzing-enabled builds of NanaZip.

## Hashes

Set of hashing tools for the validation of hash algorithms provided by NanaZip.

- xxhsum.exe from https://github.com/Cyan4973/xxHash/releases/download/v0.8.4/xxhsum_win64_v0_8_4.zip

## MSYS2

MSYS2 is a collection of tools and libraries providing you with an easy-to-use
environment for building, installing and running native Windows software.

Read https://www.msys2.org for more information.

Due to MSYS2 is huge, we only include x64 binaries of some useful commands.

### Contents used in NanaZip Test Suite (K7Tests)

Link: https://github.com/msys2/msys2-installer/releases/download/2025-12-13/msys2-base-x86_64-20251213.tar.xz

Here are the commands included in this repository:

- find
- sha256sum
- sort
- xargs

## OpenSSL

Binaries taken from https://github.com/openssl/installer/releases/download/testing_release/OpenSSL-x64-hybridCRT-4.0.1.msi
for validation of hashing algorithms.

Read https://openssl-corporation.org/blog/windows-installer.html for more
information.

## Zstd

Binaries taken from https://github.com/meta/zstd/releases/download/v1.6.0/zstd-v1.6.0-win64.zip for validation of the Zstd implementation.

Read https://github.com/meta/zstd for more information.

## TestData/Artificial

Taken from https://corpus.canterbury.ac.nz/resources/artificl.zip.

Read https://corpus.canterbury.ac.nz for more information.

## TestData/Canterbury

Taken from https://corpus.canterbury.ac.nz/resources/cantrbry.zip

Read https://corpus.canterbury.ac.nz for more information.

## TestData/Executables/7z*

7-Zip executables taken from historical releases:
https://www.7-zip.org/download.html

## TestData/Executables/Ping*.efi

Taken from the EDK2 UDK 2017:
https://github.com/tianocore/edk2/releases/tag/vUDK2017

## TestData/Executables/rufus-4.6_arm.exe

The Rufus 4.6 ARM binary: https://github.com/pbatard/rufus/releases/tag/v4.6

## TestData/Executables/sudo-*.exe

Binaries of Debian's Sudo package, renamed with .exe extension to force enable
the analysis of file data and the use of compression filters:
https://packages.debian.org/sid/sudo

## TestData/NanaZip.Codecs.Samples/Electron.Sample.asar

Unknown origin.

## TestData/NanaZip.Codecs.Samples/ROMFS.Sample.img

Extracted from C file from:
https://github.com/apache/nuttx/blob/nuttx-3.15/examples/romfs/romfs_testdir.h

## TestData/NanaZip.Codecs.Samples/WebAssembly.Sample.wasm

Simple "Hello World" WebAssembly WASI Application created by Kenji Mouri.

## TestData/NanaZip.Codecs.Samples/ZealFS.V1.Sample.img

Simple image with folders created by Kenji Mouri.

## TestData/CVE/CVE-2024-11477.zstd

Taken from the PoC available here:
https://github.com/TheN00bBuilder/cve-2024-11477-writeup

## TestData/CVE/CVE-2025-11001.zip

Created from the CVE-2025-11001 PoC script here:
https://github.com/pacbypass/CVE-2025-11001

## TestData/CVE/CVE-2025-55188.tar

Taken from the CVE-2025-55188 PoC available here:
https://github.com/lunbun/CVE-2025-55188

## TestData/CVE/JarLob/*

Created from the PoC generators for GHSL-2026-116 to GHSL-2026-122 by Jaroslav
Lobačevski:
https://securitylab.github.com/advisories/GHSL-2026-115_GHSL-2026-122_7-zip/

## TestData/CVE/CVE-2026-58052.rar

Created from the CVE-2026-58052 PoC available here:
https://github.com/bikini/exploitarium/tree/main/7zip-rar5-motw-chain-poc

## TestData/hg19.fa.dk.bin

This is a 32MiB slice starting from offset 2816MiB of the uncompressed file
`hg19.fa` obtained from the `hg19.fa.gz` genome sequence downloaded from here:
https://hgdownload.cse.ucsc.edu/goldenPath/hg19/bigZips/initial

The MD5 sum of the compressed source file:

```806c02398f5ac5da8ffd6da2d1d5d1a9  hg19.fa.gz```
