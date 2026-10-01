defmodule ZambiaMobileNetworks.MixProject do
  use Mix.Project

  @version "0.2.0"
  @source_url "https://github.com/ZedTechInfo/Zambian-Mobile-Identifier"

  def project do
    [
      app: :zambia_mobile_networks,
      version: @version,
      elixir: "~> 1.15",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      description: description(),
      package: package(),
      name: "ZambiaMobileNetworks",
      source_url: @source_url,
      docs: [
        main: "readme",
        extras: ["README.md", "CHANGELOG.md", "LICENSE"],
        source_ref: "v#{@version}"
      ]
    ]
  end

  def application do
    [extra_applications: [:logger]]
  end

  defp deps do
    [
      {:ex_doc, "~> 0.40.4", only: :dev, runtime: false}
    ]
  end

  defp description do
    "Identify Zambian mobile networks (Airtel, MTN, Zamtel) from a phone number."
  end

  defp package do
    [
      licenses: ["MIT"],
      maintainers: ["cyb3rk1d"],
      links: %{"GitHub" => @source_url},
      files: ~w(lib priv mix.exs README.md CHANGELOG.md LICENSE .formatter.exs)
    ]
  end
end
