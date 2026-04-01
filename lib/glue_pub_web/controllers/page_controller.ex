defmodule GluePubWeb.PageController do
  use GluePubWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
