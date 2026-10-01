# Changelog

## v0.2.0

- `normalize/2`: returns the 10-digit local format (`0971234567`), or the 9-digit
  form with `:strip` (`971234567`); `nil` if the number isn't valid length.
- `detect/1` documented and tested for 9-digit numbers without the leading `0`.
- **Breaking:** Zed Mobile (`:zed`) removed — the network has shut down. `098`
  numbers now return `nil`, and `label(:zed)` no longer exists.

## v0.1.0

- Initial release: `detect/1`, `supports?/2`, `networks/0`, `prefixes/1`, `label/1`
  for Airtel, MTN, Zamtel and Zed Mobile.
- Zed Mobile (`:zed`): `098`, plus `078`/`058` reserved but not yet officially
  enabled by the provider (detected pre-emptively).
- `logo/2`: bundled 200x200 PNG logos as base64 `data:` URIs, with an optional
  custom-image override.
