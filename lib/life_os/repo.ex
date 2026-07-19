defmodule LifeOs.Repo do
  use Ecto.Repo,
    otp_app: :life_os,
    adapter: Ecto.Adapters.Postgres
end
