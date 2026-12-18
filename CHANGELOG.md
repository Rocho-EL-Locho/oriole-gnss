# Changelog

## 1.0.0 (2026-12-18)

First release as a separate repository, moved from the private package `gnss-google-oriole` r5.
Behaviour is unchanged; sources, comments, log messages and names were translated to English.

Renames:

- `gnss-oriole-kette` -> `gnss-oriole-chain`
- `logdw_empfaenger.py` -> `logdw_receiver.py` (tests: `test_logdw_receiver.py`)
- `GNSS_SUPL=aus` -> `GNSS_SUPL=off`
- `GNSS_LOG=voll` -> `GNSS_LOG=full`
- `GNSS_ORIOLE_LTO_SPERRE` -> `GNSS_ORIOLE_LTO_LOCK`
- `GNSS_ORIOLE_DATEN` -> `GNSS_ORIOLE_DATA`
- `ERSATZ_POSITION` (in `/etc/gnss-oriole.conf`) -> `FALLBACK_POSITION`
- receiver options `--bereit` -> `--ready`, `--leerlauf` -> `--idle`
- run-time files `letzte-position` -> `last-position` (a stored last position is not migrated), `lhd-bereit` -> `lhd-ready`, `lto2.dat.neu` -> `lto2.dat.new`
- C helpers: `GNSS_SUPL=aus` -> `off`; license marker GPL-2.0 -> GPL-3.0-or-later
