defmodule Prueba.Games.Game do
  use Ecto.Schema
  import Ecto.Changeset

  alias Prueba.Accounts.User

  schema "games" do
    field :starting_money, :float

    timestamps(type: :utc_datetime)

    belongs_to :teacher, User, foreign_key: :teacher_id
  end

  @doc false
  def changeset(game, attrs) do
    game
    |> cast(attrs, [:starting_money, :teacher_id])
    |> validate_required([:starting_money, :teacher_id])
  end
end
