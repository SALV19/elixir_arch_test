defmodule Prueba.Games.Lobby do
  use Ecto.Schema
  import Ecto.Changeset

  alias Prueba.Games.Game

  schema "lobbies" do
    field :join_key, :string

    timestamps(type: :utc_datetime)

    belongs_to :game, Game
  end

  @doc false
  def changeset(lobby, attrs) do
    lobby
    |> cast(attrs, [:join_key, :game_id])
    |> validate_required([:join_key, :game_id])
    |> unique_constraint([:join_key, :game_id])
  end
end
