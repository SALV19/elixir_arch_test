defmodule PruebaWeb.LobbyLive.Join do
  use PruebaWeb, :live_view

  alias Prueba.Games

  @impl true
  def render(assigns) do
    ~H"""
    <div class="container">
      <form phx-submit="join_lobby" class="">
        <div class="">
          <label for="join_key">Clave de acceso</label>
          <input type="text" id="join_key" name="join_key" class="" />
        </div>
         <.link class="text-blue underline" navigate="/lobbies/new">Soy profesor</.link>
        <button type="submit" class="px-3 py-2 rounded-md bg-blue-600 hover:bg-blue-500">
          Join Lobby
        </button>
      </form>
    </div>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  @impl true
  def handle_event("join_lobby", %{"join_key" => join_key}, socket) do
    case Games.get_lobby!(join_key) do
      nil ->
        {:noreply,
         socket
         |> put_flash(:error, message: "No lobby found with that key")}

      _lobby ->
        {:noreply,
         socket
         |> push_navigate(to: "/game")}
    end
  end
end
