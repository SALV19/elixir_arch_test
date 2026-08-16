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

      <.form for={@form} id="lobby-form" phx-change="validate" phx-submit="save">
        <.input field={@form[:join_key]} type="text" label="Join key" />
        <footer>
          <.button phx-disable-with="Saving..." variant="primary">Save Lobby</.button>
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

  def handle_event("save", %{"lobby" => lobby_params}, socket) do
    save_lobby(socket, socket.assigns.live_action, lobby_params)
  end

  defp save_lobby(socket, :edit, lobby_params) do
    case Games.update_lobby(socket.assigns.lobby, lobby_params) do
      {:ok, lobby} ->
        {:noreply,
         socket
         |> put_flash(:info, "Lobby updated successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, lobby))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_lobby(socket, :new, lobby_params) do
    case Games.create_lobby(lobby_params) do
      {:ok, lobby} ->
        {:noreply,
         socket
         |> put_flash(:info, "Lobby created successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, lobby))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp return_path("index", _lobby), do: ~p"/lobbies"
  defp return_path("show", lobby), do: ~p"/lobbies/#{lobby}"
end
