defmodule PruebaWeb.LobbyLive.Index do
  use PruebaWeb, :live_view

  alias Prueba.Games

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Listing Lobbies
        <:actions>
          <.button variant="primary" navigate={~p"/lobbies/new"}>
            <.icon name="hero-plus" /> New Lobby
          </.button>
        </:actions>
      </.header>

      <.table
        id="lobbies"
        rows={@streams.lobbies}
        row_click={fn {_id, lobby} -> JS.navigate(~p"/lobbies/#{lobby}") end}
      >
        <:col :let={{_id, lobby}} label="Join key">{lobby.join_key}</:col>
        <:action :let={{_id, lobby}}>
          <div class="sr-only">
            <.link navigate={~p"/lobbies/#{lobby}"}>Show</.link>
          </div>
          <.link navigate={~p"/lobbies/#{lobby}/edit"}>Edit</.link>
        </:action>
        <:action :let={{id, lobby}}>
          <.link
            phx-click={JS.push("delete", value: %{id: lobby.id}) |> hide("##{id}")}
            data-confirm="Are you sure?"
          >
            Delete
          </.link>
        </:action>
      </.table>
    </Layouts.app>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Listing Lobbies")
     |> stream(:lobbies, list_lobbies())}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    lobby = Games.get_lobby!(id)
    {:ok, _} = Games.delete_lobby(lobby)

    {:noreply, stream_delete(socket, :lobbies, lobby)}
  end

  defp list_lobbies() do
    Games.list_lobbies()
  end
end
