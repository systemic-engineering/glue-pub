defmodule GluePubWeb.Router do
  use GluePubWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {GluePubWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  scope "/", GluePubWeb do
    pipe_through :browser

    live "/", EssayLive
    live "/join", JoinLive
    live "/newsletter", NewsletterLive
  end
end
