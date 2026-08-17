defmodule Prueba.Accounts.UserRole do
  use Ecto.Schema
  import Ecto.Changeset

  alias Prueba.Accounts.{User, Role}

  @primary_key false
  schema "user_roles" do
    belongs_to :user, User
    belongs_to :role, Role
  end

  @doc false
  def changeset(user, attrs) do
    user
    |> cast(attrs, [:user_id, :role_id])
    |> validate_required([:user_id, :role_id])
  end
end
