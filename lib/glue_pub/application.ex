defmodule GluePub.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      GluePubWeb.Telemetry,
      GluePub.Repo,
      {DNSCluster, query: Application.get_env(:glue_pub, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: GluePub.PubSub},
      # Start a worker by calling: GluePub.Worker.start_link(arg)
      # {GluePub.Worker, arg},
      # Start to serve requests, typically the last entry
      GluePubWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: GluePub.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    GluePubWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
