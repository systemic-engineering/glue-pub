import Config

config :glue_pub, GluePubWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "byOC2lNTpWWLDAImCI/nnNoBaOVEVtDCuIKedMr2Cqs5B70JRN4RpfFc1bB5AH9N",
  server: false

config :logger, level: :warning
config :phoenix, :plug_init_mode, :runtime
config :phoenix_live_view, enable_expensive_runtime_checks: true
