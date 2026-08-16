defmodule Prueba.GamesFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Prueba.Games` context.
  """

  @doc """
  Generate a game.
  """
  def game_fixture(attrs \\ %{}) do
    {:ok, game} =
      attrs
      |> Enum.into(%{
        starting_money: 120.5
      })
      |> Prueba.Games.create_game()

    game
  end

  @doc """
  Generate a unique lobby join_key.
  """
  def unique_lobby_join_key, do: "some join_key#{System.unique_integer([:positive])}"

  @doc """
  Generate a lobby.
  """
  def lobby_fixture(attrs \\ %{}) do
    {:ok, lobby} =
      attrs
      |> Enum.into(%{
        join_key: unique_lobby_join_key()
      })
      |> Prueba.Games.create_lobby()

    lobby
  end
end
