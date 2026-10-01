defmodule ZambiaMobileNetworksTest do
  use ExUnit.Case
  doctest ZambiaMobileNetworks

  test "detects local prefixes" do
    for p <- ~w(097 077 057), do: assert(ZambiaMobileNetworks.detect(p <> "1234567") == :airtel)
    for p <- ~w(096 076 056), do: assert(ZambiaMobileNetworks.detect(p <> "1234567") == :mtn)
    for p <- ~w(095 075 055), do: assert(ZambiaMobileNetworks.detect(p <> "1234567") == :zamtel)
  end

  test "detects 9-digit numbers without the leading 0" do
    assert ZambiaMobileNetworks.detect("971234567") == :airtel
    assert ZambiaMobileNetworks.detect("76 123 4567") == :mtn
    assert ZambiaMobileNetworks.detect("551234567") == :zamtel
  end

  test "normalize/2 returns 10-digit local, or 9-digit with :strip" do
    for n <- ~w(0971234567 971234567 260971234567 +260971234567) do
      assert ZambiaMobileNetworks.normalize(n) == "0971234567"
      assert ZambiaMobileNetworks.normalize(n, :strip) == "971234567"
    end

    assert ZambiaMobileNetworks.normalize("09712345") == nil
    assert ZambiaMobileNetworks.normalize("09712345", :strip) == nil
    assert ZambiaMobileNetworks.normalize(nil) == nil
  end

  test "Zed Mobile is shut down and unsupported" do
    for p <- ~w(098 078 058), do: assert(ZambiaMobileNetworks.detect(p <> "1234567") == nil)
    assert ZambiaMobileNetworks.logo(:zed) == nil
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
    assert Enum.sort(ZambiaMobileNetworks.networks()) == [:airtel, :mtn, :zamtel]
    assert ZambiaMobileNetworks.label(:mtn) == "MTN"
    assert ZambiaMobileNetworks.prefixes(:zamtel) == ~w(95 75 55)
  end

  test "logos" do
    for n <- ZambiaMobileNetworks.networks() do
      assert "data:image/png;base64," <> _ = ZambiaMobileNetworks.logo(n)
    end

    assert ZambiaMobileNetworks.logo(:unknown) == nil

    assert ZambiaMobileNetworks.logo(:mtn, "custom-bytes") ==
             "data:image/png;base64," <> Base.encode64("custom-bytes")
  end
end
