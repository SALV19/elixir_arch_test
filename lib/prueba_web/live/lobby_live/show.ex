defmodule PruebaWeb.LobbyLive.Show do
  use PruebaWeb, :live_view

  alias Prueba.Games

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Lobby {@lobby.id}
        <:subtitle>This is a lobby record from your database.</:subtitle>
        <:actions>
          <.button navigate={~p"/lobbies"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/lobbies/#{@lobby}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit lobby
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Join key">{@lobby.join_key}</:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show Lobby")
     |> assign(:lobby, Games.get_lobby!(id))}
  end
end
