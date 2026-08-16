defmodule Prueba.Repo.Migrations.CreateLobbies do
  use Ecto.Migration

  def change do
    create table(:lobbies) do
      add :join_key, :string
      add :game_id, references(:games, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create unique_index(:lobbies, [:join_key])
    create index(:lobbies, [:game_id])
  end
end
