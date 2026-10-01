defmodule ZambiaMobileNetworks do
  @moduledoc """
  Identify Zambian mobile networks (Airtel, MTN, Zamtel) from a phone number.

  The operator prefix is the first two digits of the 9-digit national number, i.e.
  after the optional leading `0` or `260` country code.

  | Network | Local         | Without `0` | With country code   |
  |---------|---------------|-------------|---------------------|
  | Airtel  | 097, 077, 057 | 97, 77, 57  | 26097, 26077, 26057 |
  | MTN     | 096, 076, 056 | 96, 76, 56  | 26096, 26076, 26056 |
  | Zamtel  | 095, 075, 055 | 95, 75, 55  | 26095, 26075, 26055 |

  > #### Zed Mobile {: .info}
  >
  > Zed Mobile (`098`) has shut down and is no longer operational, so it is not
  > supported; its numbers return `nil`.
  """

  @prefixes %{
    airtel: ~w(97 77 57),
    mtn: ~w(96 76 56),
    zamtel: ~w(95 75 55)
    # Zed Mobile (98) shut down — intentionally unsupported.
  }

  @type network :: :airtel | :mtn | :zamtel

  @doc "Returns the supported networks."
  @spec networks() :: [network()]
  def networks, do: Map.keys(@prefixes)

  @doc "Operator prefixes for a network."
  @spec prefixes(network()) :: [String.t()]
  def prefixes(network), do: Map.get(@prefixes, network, [])

  @doc "Human-readable label for a network."
  @spec label(network()) :: String.t()
  def label(:airtel), do: "Airtel"
  def label(:mtn), do: "MTN"
  def label(:zamtel), do: "Zamtel"

  @doc """
  Detects the network for an MSISDN, or `nil` if unrecognised.

  Accepts local (`0XY…`), 9-digit (`XY…`) and country-code (`260XY…`, `+260 XY…`)
  formats.

  ## Examples

      iex> ZambiaMobileNetworks.detect("0971234567")
      :airtel

      iex> ZambiaMobileNetworks.detect("260761234567")
      :mtn

      iex> ZambiaMobileNetworks.detect("+260 95 123 4567")
      :zamtel

      iex> ZambiaMobileNetworks.detect("971234567")
      :airtel

      iex> ZambiaMobileNetworks.detect("0911234567")
      nil
  """
  @spec detect(String.t()) :: network() | nil
  def detect(msisdn) when is_binary(msisdn) do
    prefix = msisdn |> national() |> String.slice(0, 2)

    Enum.find_value(@prefixes, fn {network, prefixes} ->
      if prefix in prefixes, do: network
    end)
  end

  def detect(_), do: nil

  @doc """
  Normalises an MSISDN to the 10-digit local format (`0XY…`), or `nil` if the
  input does not reduce to a 9-digit national number.

  Pass `:strip` to drop the leading `0` and get the 9-digit form instead.

  ## Examples

      iex> ZambiaMobileNetworks.normalize("+260 97 123 4567")
      "0971234567"

      iex> ZambiaMobileNetworks.normalize("971234567")
      "0971234567"

      iex> ZambiaMobileNetworks.normalize("+260 97 123 4567", :strip)
      "971234567"

      iex> ZambiaMobileNetworks.normalize("12345")
      nil
  """
  @spec normalize(String.t(), :strip | nil) :: String.t() | nil
  def normalize(msisdn, format \\ nil)

  def normalize(msisdn, format) when is_binary(msisdn) and format in [nil, :strip] do
    case national(msisdn) do
      <<_::binary-size(9)>> = digits -> if format == :strip, do: digits, else: "0" <> digits
      _ -> nil
    end
  end

  def normalize(_, _), do: nil

  @doc """
  Whether the MSISDN belongs to the given network.

  ## Examples

      iex> ZambiaMobileNetworks.supports?("0961234567", :mtn)
      true

      iex> ZambiaMobileNetworks.supports?("0961234567", :airtel)
      false
  """
  @spec supports?(String.t(), network()) :: boolean()
  def supports?(msisdn, network), do: detect(msisdn) == network

  @doc """
  Returns the network logo as a base64 `data:` URI (200x200 PNG), or `nil` for an
  unknown network.

  Pass `custom` (a file path or raw image binary) to use your own logo instead of
  the bundled one. The custom image is returned encoded as-is — it is not resized.

      iex> "data:image/png;base64," <> _ = ZambiaMobileNetworks.logo(:mtn)
  """
  @spec logo(network(), Path.t() | binary() | nil) :: String.t() | nil
  def logo(network, custom \\ nil)

  def logo(_network, custom) when is_binary(custom) do
    bin = if File.regular?(custom), do: File.read!(custom), else: custom
    "data:image/png;base64," <> Base.encode64(bin)
  end

  def logo(network, nil) when is_map_key(@prefixes, network) do
    path = Application.app_dir(:zambia_mobile_networks, "priv/logos/#{network}.png")
    "data:image/png;base64," <> Base.encode64(File.read!(path))
  end

  def logo(_network, nil), do: nil

  defp national(msisdn), do: msisdn |> String.replace(~r/\D/, "") |> strip_country_code()

  defp strip_country_code("260" <> rest), do: rest
  defp strip_country_code("0" <> rest), do: rest
  defp strip_country_code(digits), do: digits
end
