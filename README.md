# src-f0f9f854de011e

Complete APKS extraction archive.

- 00-original: original package (large files may be split into parts)
- 01-apks-extracted: all APK split files
- 02-apktool: decoded APK resources and smali
- 03-jadx: decompiled Java/Kotlin sources
- 04-reports: manifests and playback analysis
- 05-tools: extraction tool versions and downloads
- 06-logs: extraction logs

See 04-reports/PLAYBACK-ANALYSIS.md for playback findings.

Large files are stored as numbered parts. Use the RESTORE.txt inside
each .parts directory to reconstruct the original file.
