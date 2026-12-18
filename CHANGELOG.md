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
- The last known position kept as `letzte-position` by older versions is taken over as `last-position`.
