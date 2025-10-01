# Forecast Mapper Notes

## Zip-by-Time Strategy
- Choose the weather element with the richest `timeRanges` as the timeline seed (prefer `Wx` when available).
- Build a lookup keyed by `startTime` to collect matching entries from `PoP`, `MinT`, `MaxT`, and `CI`.
- When timestamps do not align, fall back to index-based pairing but skip trailing data that lacks a match to avoid inconsistent periods.
- Generate `WeatherPeriod` instances by zipping each time window with the gathered values.

## Null and Empty Guards
- Treat missing `records`, `locations`, or `weatherElement` arrays as an empty dataset and return an empty list of periods.
- Drop `timeRanges` entries that have empty strings or unparsable dates; continue processing the remaining ranges.
- Coerce numeric strings with `int.tryParse`/`double.tryParse`; leave the domain field null on failure instead of throwing.
- Normalize input location aliases (台/臺) before constructing the `WeatherForecast` to keep repository lookups consistent.
