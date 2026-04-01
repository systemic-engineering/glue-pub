defmodule GluePubWeb.EssayLive do
  @moduledoc """
  Landing page — hosts "Eventually Consistent" and the public glue surface.
  """
  use GluePubWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Eventually Consistent")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="px-4 py-10 sm:px-6 sm:py-28 lg:px-8 xl:px-28 xl:py-32">
      <div class="mx-auto max-w-2xl">
        <h1 class="text-4xl font-bold tracking-tight">Eventually Consistent</h1>
        <p class="mt-6 text-lg leading-8 text-base-content/70">
          The essay lives here.
        </p>
      </div>
    </div>
    """
  end
end
