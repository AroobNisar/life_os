defmodule LifeOs.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      LifeOsWeb.Telemetry,
      LifeOs.Repo,
      {DNSCluster, query: Application.get_env(:life_os, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: LifeOs.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: LifeOs.Finch},
      # Start a worker by calling: LifeOs.Worker.start_link(arg)
      # {LifeOs.Worker, arg},
      # Start to serve requests, typically the last entry
      LifeOsWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: LifeOs.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    LifeOsWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
