defmodule Prueba.Repo.Migrations.CreateLobbyParticipants do
  use Ecto.Migration

  def change do
    create table(:lobby_participants, primary_key: false) do
      add :lobby_id, references(:lobbies, on_delete: :delete_all), null: false
      add :user_id, references(:users, on_delete: :delete_all), null: false
    end

    create unique_index(:lobby_participants, [:lobby_id, :user_id])
  end
end
