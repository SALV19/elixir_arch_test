defmodule Prueba.GamesTest do
  use Prueba.DataCase

  alias Prueba.Games

  describe "games" do
    alias Prueba.Games.Game

    import Prueba.GamesFixtures

    @invalid_attrs %{starting_money: nil}

    test "list_games/0 returns all games" do
      game = game_fixture()
      assert Games.list_games() == [game]
    end

    test "get_game!/1 returns the game with given id" do
      game = game_fixture()
      assert Games.get_game!(game.id) == game
    end

    test "create_game/1 with valid data creates a game" do
      valid_attrs = %{starting_money: 120.5}

      assert {:ok, %Game{} = game} = Games.create_game(valid_attrs)
      assert game.starting_money == 120.5
    end

    test "create_game/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Games.create_game(@invalid_attrs)
    end

    test "update_game/2 with valid data updates the game" do
      game = game_fixture()
      update_attrs = %{starting_money: 456.7}

      assert {:ok, %Game{} = game} = Games.update_game(game, update_attrs)
      assert game.starting_money == 456.7
    end

    test "update_game/2 with invalid data returns error changeset" do
      game = game_fixture()
      assert {:error, %Ecto.Changeset{}} = Games.update_game(game, @invalid_attrs)
      assert game == Games.get_game!(game.id)
    end

    test "delete_game/1 deletes the game" do
      game = game_fixture()
      assert {:ok, %Game{}} = Games.delete_game(game)
      assert_raise Ecto.NoResultsError, fn -> Games.get_game!(game.id) end
    end

    test "change_game/1 returns a game changeset" do
      game = game_fixture()
      assert %Ecto.Changeset{} = Games.change_game(game)
    end
  end

  describe "lobbies" do
    alias Prueba.Games.Lobby

    import Prueba.GamesFixtures

    @invalid_attrs %{join_key: nil}

    test "list_lobbies/0 returns all lobbies" do
      lobby = lobby_fixture()
      assert Games.list_lobbies() == [lobby]
    end

    test "get_lobby!/1 returns the lobby with given id" do
      lobby = lobby_fixture()
      assert Games.get_lobby!(lobby.id) == lobby
    end

    test "create_lobby/1 with valid data creates a lobby" do
      valid_attrs = %{join_key: "some join_key"}

      assert {:ok, %Lobby{} = lobby} = Games.create_lobby(valid_attrs)
      assert lobby.join_key == "some join_key"
    end

    test "create_lobby/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Games.create_lobby(@invalid_attrs)
    end

    test "update_lobby/2 with valid data updates the lobby" do
      lobby = lobby_fixture()
      update_attrs = %{join_key: "some updated join_key"}

      assert {:ok, %Lobby{} = lobby} = Games.update_lobby(lobby, update_attrs)
      assert lobby.join_key == "some updated join_key"
    end

    test "update_lobby/2 with invalid data returns error changeset" do
      lobby = lobby_fixture()
      assert {:error, %Ecto.Changeset{}} = Games.update_lobby(lobby, @invalid_attrs)
      assert lobby == Games.get_lobby!(lobby.id)
    end

    test "delete_lobby/1 deletes the lobby" do
      lobby = lobby_fixture()
      assert {:ok, %Lobby{}} = Games.delete_lobby(lobby)
      assert_raise Ecto.NoResultsError, fn -> Games.get_lobby!(lobby.id) end
    end

    test "change_lobby/1 returns a lobby changeset" do
      lobby = lobby_fixture()
      assert %Ecto.Changeset{} = Games.change_lobby(lobby)
    end
  end
end
