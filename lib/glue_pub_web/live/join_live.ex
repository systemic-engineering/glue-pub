defmodule GluePubWeb.JoinLive do
  @moduledoc """
  Passkey signup flow.
  """
  use GluePubWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Join")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="px-4 py-10 sm:px-6 sm:py-28 lg:px-8 xl:px-28 xl:py-32">
      <div class="mx-auto max-w-md">
        <h1 class="text-3xl font-bold tracking-tight">Join</h1>
        <p class="mt-4 text-base-content/70">
          Passkey signup. Coming soon.
        </p>
      </div>
    </div>
    """
  end
end
