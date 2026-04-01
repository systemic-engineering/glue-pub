defmodule GluePub.Repo do
  use Ecto.Repo,
    otp_app: :glue_pub,
    adapter: Ecto.Adapters.Postgres
end
