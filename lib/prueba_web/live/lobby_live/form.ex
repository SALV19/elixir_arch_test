defmodule PruebaWeb.LobbyLive.Form do
  use PruebaWeb, :live_view

  alias Prueba.Games
  alias Prueba.Games.Lobby

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@page_title}
        <:subtitle>Use this form to manage lobby records in your database.</:subtitle>
      </.header>

      <p :if={@lobby_key}>
        Lobby key: {@lobby_key}
      </p>

      <.form for={@form} id="lobby-form" phx-change="validate" phx-submit="save">
        <footer>
          <.button phx-disable-with="Saving..." variant="primary">Create Lobby</.button>
          <.button navigate={return_path(@return_to, @lobby)}>Cancel</.button>
        </footer>
      </.form>
    </Layouts.app>
    """
  end

  @impl true
  def mount(params, _session, socket) do
    {:ok,
     socket
     |> assign(:return_to, return_to(params["return_to"]))
     |> assign(lobby_key: false)
     |> apply_action(socket.assigns.live_action, params)}
  end

  defp return_to("show"), do: "show"
  defp return_to(_), do: "index"

  defp apply_action(socket, :edit, %{"id" => id}) do
    lobby = Games.get_lobby!(id)

    socket
    |> assign(:page_title, "Edit Lobby")
    |> assign(:lobby, lobby)
    |> assign(:form, to_form(Games.change_lobby(lobby)))
  end

  defp apply_action(socket, :new, _params) do
    lobby = %Lobby{}

    socket
    |> assign(:page_title, "New Lobby")
    |> assign(:lobby, lobby)
    |> assign(:form, to_form(Games.change_lobby(lobby)))
  end

  @impl true
  def handle_event("validate", %{"lobby" => lobby_params}, socket) do
    changeset = Games.change_lobby(socket.assigns.lobby, lobby_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", _params, socket) do
    random_lobby_key = for _ <- 1..6, into: "", do: <<Enum.random(?a..?z)>>
    save_lobby(socket, socket.assigns.live_action, %{join_key: random_lobby_key})
  end

  defp save_lobby(socket, :edit, lobby_params) do
    case Games.update_lobby(socket.assigns.lobby, lobby_params) do
      {:ok, _lobby} ->
        {:noreply,
         socket
         |> put_flash(:info, "Lobby updated successfully")
         |> assign(lobby_key: Map.get(lobby_params, :join_key))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_lobby(socket, :new, lobby_params) do
    game_params =
      Map.merge(lobby_params, %{
        teacher_id: socket.assigns.current_scope.user.id,
        starting_money: 1000
      })

    case Games.create_lobby(game_params) do
      {:ok, _lobby} ->
        {:noreply,
         socket
         |> put_flash(:info, "Lobby created successfully")
         |> assign(lobby_key: Map.get(lobby_params, :join_key))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp return_path("index", _lobby), do: ~p"/lobbies"
  defp return_path("show", lobby), do: ~p"/lobbies/#{lobby}"
end
