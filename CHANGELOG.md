# Changelog

## v0.1.0

- Initial release: `detect/1`, `supports?/2`, `networks/0`, `prefixes/1`, `label/1`
  for Airtel, MTN, Zamtel and Zed Mobile.
- Zed Mobile (`:zed`): `098`, plus `078`/`058` reserved but not yet officially
  enabled by the provider (detected pre-emptively).
- `logo/2`: bundled 200x200 PNG logos as base64 `data:` URIs, with an optional
  custom-image override.
