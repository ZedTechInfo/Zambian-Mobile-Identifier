defmodule ZambiaMobileNetworksTest do
  use ExUnit.Case
  doctest ZambiaMobileNetworks

  test "detects local prefixes" do
    for p <- ~w(097 077 057), do: assert ZambiaMobileNetworks.detect(p <> "1234567") == :airtel
    for p <- ~w(096 076 056), do: assert ZambiaMobileNetworks.detect(p <> "1234567") == :mtn
    for p <- ~w(095 075 055), do: assert ZambiaMobileNetworks.detect(p <> "1234567") == :zamtel
    for p <- ~w(098 078 058), do: assert ZambiaMobileNetworks.detect(p <> "1234567") == :zed
  end

  test "detects country-code prefixes" do
    assert ZambiaMobileNetworks.detect("260971234567") == :airtel
    assert ZambiaMobileNetworks.detect("+260 76 123 4567") == :mtn
    assert ZambiaMobileNetworks.detect("260551234567") == :zamtel
  end

  test "unknown prefix returns nil" do
    assert ZambiaMobileNetworks.detect("0911234567") == nil
    assert ZambiaMobileNetworks.detect("") == nil
    assert ZambiaMobileNetworks.detect(nil) == nil
  end

  test "helpers" do
    assert ZambiaMobileNetworks.supports?("0971234567", :airtel)
    refute ZambiaMobileNetworks.supports?("0971234567", :mtn)
    assert Enum.sort(ZambiaMobileNetworks.networks()) == [:airtel, :mtn, :zamtel, :zed]
    assert ZambiaMobileNetworks.label(:mtn) == "MTN"
    assert ZambiaMobileNetworks.label(:zed) == "Zed Mobile"
    assert ZambiaMobileNetworks.prefixes(:zamtel) == ~w(95 75 55)
  end

  test "logos" do
    for n <- ZambiaMobileNetworks.networks() do
      assert "data:image/png;base64," <> _ = ZambiaMobileNetworks.logo(n)
    end

    assert ZambiaMobileNetworks.logo(:unknown) == nil
    assert ZambiaMobileNetworks.logo(:mtn, "custom-bytes") == "data:image/png;base64," <> Base.encode64("custom-bytes")
  end
end
