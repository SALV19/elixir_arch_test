defmodule PruebaWeb.LobbyLive.Join do
  use PruebaWeb, :live_view

  alias Prueba.Games

  @impl true
  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  @impl true
  def handle_event("join_lobby", %{"join_key" => join_key}, socket) do
    case Games.get_lobby_by_key(join_key) do
      nil ->
        {:noreply,
         socket
         |> put_flash(:error, "No lobby found with that key")}

      _lobby ->
        IO.puts("lobby")

        {:noreply,
         socket
         |> push_navigate(to: ~p"/games/#{join_key}")}
    end
  end
end
