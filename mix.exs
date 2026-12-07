defmodule KeyConvert.MixProject do
  use Mix.Project

  @github_url "https://github.com/smitparaggua/key_convert"
  @version "0.6.0"

  def project do
    [
      app: :key_convert,
      version: @version,
      elixir: "~> 1.5",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      name: "KeyConvert",
      docs: docs(),
      package: package(),
    ]
  end

  def application do
    [
      extra_applications: [:logger]
    ]
  end

  defp deps do
    [
      {:ex_doc, "~> 0.40.0", only: :dev, runtime: false}
    ]
  end

  defp package do
    [
      description: "Convenience functions for converting Map keys",
      maintainers: ["John Smith Paraggua"],
      licenses: ["MIT"],
      links: %{"GitHub" => @github_url}
    ]
  end

  defp docs do
    [
      extras: [
        "LICENSE.md": [title: "License"],
        "README.md": [title: "Overview"]
      ],
      main: "readme",
      source_url: @github_url,
      homepage_url: @github_url,
      formatters: ["html"]
    ]
  end
end
