defmodule Prueba.Repo.Migrations.CreateGames do
  use Ecto.Migration

  def change do
    create table(:games) do
      add :starting_money, :float
      add :teacher_id, references(:users, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:games, [:teacher_id])
  end
end
