defmodule PruebaWeb.GameLive.Show do
  use PruebaWeb, :live_view

  alias Prueba.Games

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Game {@key}
      </.header>

      <form id="game-form" phx-submit="use_money">
        <label for="amont">Amount</label>
        <input
          id="amount"
          class="bg-white mx-2 rounded-sm text-black"
          type="number"
          name="amount"
        />
        <button
          type="submit"
          class="bg-blue-700 hover:bg-blue-600 rounded-sm text-white px-2 py-1 mt-"
        >
          Submit
        </button>
      </form>

      <.list>
        <:item title="Starting money">
          {:erlang.float_to_binary(@money, decimals: 2)}
        </:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => key}, _session, socket) do
    lobby = Games.get_lobby_by_key(key)
    Phoenix.PubSub.subscribe(Prueba.PubSub, "game-#{key}")

    {:ok,
     socket
     |> assign(:page_title, "Show Game")
     |> assign(:key, key)
     |> assign(:money, Games.get_game!(lobby.game_id).starting_money)}
  end

  @impl true
  def handle_event("use_money", %{"amount" => amount}, socket) do
    # Handle event logic here
    key = socket.assigns.key

    case amount do
      0 ->
        nil

      amount ->
        Phoenix.PubSub.broadcast(Prueba.PubSub, "game-#{key}", %{update_money: amount})
    end

    {:noreply, socket}
  end

  @impl true
  def handle_info(%{update_money: amount}, socket) do
    money = socket.assigns.money
    {amount, _} = Float.parse(amount)

    {:noreply,
     socket
     |> assign(money: money + amount)}
  end

  @impl true
  def handle_info(:error, socket) do
    # Handle info message
    IO.puts("Error")
    {:noreply, socket}
  end
end
