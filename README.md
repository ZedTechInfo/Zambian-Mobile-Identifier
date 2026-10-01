# Zambia Mobile Networks

Identify Zambian mobile networks (**Airtel**, **MTN**, **Zamtel**) from a phone number.

## Prefixes

| Network | Local         | Without `0` | With country code (260) |
|---------|---------------|-------------|-------------------------|
| Airtel  | 097, 077, 057 | 97, 77, 57  | 26097, 26077, 26057     |
| MTN     | 096, 076, 056 | 96, 76, 56  | 26096, 26076, 26056     |
| Zamtel  | 095, 075, 055 | 95, 75, 55  | 26095, 26075, 26055     |

> **Note:** Zed Mobile (`098`) has shut down and is no longer operational, so it is not supported — its numbers return `nil`.

## Installation

Add `zambia_mobile_networks` to your deps in `mix.exs`:

```elixir
def deps do
  [
    {:zambia_mobile_networks, "~> 0.2"}
  ]
end
```

## Usage

```elixir
ZambiaMobileNetworks.detect("0971234567")       # :airtel
ZambiaMobileNetworks.detect("260761234567")     # :mtn
ZambiaMobileNetworks.detect("+260 95 123 4567") # :zamtel
ZambiaMobileNetworks.detect("971234567")        # :airtel (leading 0 optional)
ZambiaMobileNetworks.detect("0911234567")       # nil

ZambiaMobileNetworks.supports?("0961234567", :mtn) # true
ZambiaMobileNetworks.label(:zamtel)                # "Zamtel"
ZambiaMobileNetworks.networks()                    # [:airtel, :mtn, :zamtel]

# Normalise to 10-digit local format, or 9-digit with :strip
ZambiaMobileNetworks.normalize("+260 97 123 4567")         # "0971234567"
ZambiaMobileNetworks.normalize("+260 97 123 4567", :strip) # "971234567"
ZambiaMobileNetworks.normalize("12345")                    # nil

# Logos — bundled 200x200 PNG as a base64 data URI
ZambiaMobileNetworks.logo(:mtn)                    # "data:image/png;base64,..."
ZambiaMobileNetworks.logo(:mtn, "path/to/logo.png") # use your own (path or binary)
```

## Test

```bash
mix test
```

## License

This project is open-source and available under the terms of the [MIT License](LICENSE).

