import Config

config :glue_pub, GluePubWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}],
  check_origin: false,
  code_reloader: true,
  debug_errors: true,
  secret_key_base: "0k3xqo+lq8XMGegRWC/6bZQ2o03f7Y6fast5AVlaYlUJVhaAIsHADsUlRS1ZGh5Y",
  watchers: [
    esbuild: {Esbuild, :install_and_run, [:glue_pub, ~w(--sourcemap=inline --watch)]},
    tailwind: {Tailwind, :install_and_run, [:glue_pub, ~w(--watch)]}
  ]

config :glue_pub, GluePubWeb.Endpoint,
  live_reload: [
    web_console_logger: true,
    patterns: [
      ~r"priv/static/(?!uploads/).*\.(js|css|png|jpeg|jpg|gif|svg)$",
      ~r"lib/glue_pub_web/(controllers|live|components)/.*\.(ex|heex)$"
    ]
  ]

config :glue_pub, dev_routes: true
config :logger, :default_formatter, format: "[$level] $message\n"
config :phoenix, :stacktrace_depth, 20
config :phoenix, :plug_init_mode, :runtime

config :phoenix_live_view,
  debug_heex_annotations: true,
  debug_attributes: true,
  enable_expensive_runtime_checks: true
