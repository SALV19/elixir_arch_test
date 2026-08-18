defmodule PruebaWeb.LobbyController do
  use PruebaWeb, :controller

  alias Prueba.Games

  def index(conn, _params) do
    items =
      Games.list_lobbies()
      |> Enum.map(fn lobby ->
        lobby
        |> Map.from_struct()
        |> Map.drop([:__meta__, :game])
      end)

    json(conn, items)
  end

  def show(conn, %{"id" => key}) do
    item = Games.get_lobby_by_key(key)
    json(conn, item)
  end
end
