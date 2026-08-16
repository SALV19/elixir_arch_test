defmodule PruebaWeb.LobbyLiveTest do
  use PruebaWeb.ConnCase

  import Phoenix.LiveViewTest
  import Prueba.GamesFixtures

  @create_attrs %{join_key: "some join_key"}
  @update_attrs %{join_key: "some updated join_key"}
  @invalid_attrs %{join_key: nil}
  defp create_lobby(_) do
    lobby = lobby_fixture()

    %{lobby: lobby}
  end

  describe "Index" do
    setup [:create_lobby]

    test "lists all lobbies", %{conn: conn, lobby: lobby} do
      {:ok, _index_live, html} = live(conn, ~p"/lobbies")

      assert html =~ "Listing Lobbies"
      assert html =~ lobby.join_key
    end

    test "saves new lobby", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/lobbies")

      assert {:ok, form_live, _} =
               index_live
               |> element("a", "New Lobby")
               |> render_click()
               |> follow_redirect(conn, ~p"/lobbies/new")

      assert render(form_live) =~ "New Lobby"

      assert form_live
             |> form("#lobby-form", lobby: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#lobby-form", lobby: @create_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/lobbies")

      html = render(index_live)
      assert html =~ "Lobby created successfully"
      assert html =~ "some join_key"
    end

    test "updates lobby in listing", %{conn: conn, lobby: lobby} do
      {:ok, index_live, _html} = live(conn, ~p"/lobbies")

      assert {:ok, form_live, _html} =
               index_live
               |> element("#lobbies-#{lobby.id} a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/lobbies/#{lobby}/edit")

      assert render(form_live) =~ "Edit Lobby"

      assert form_live
             |> form("#lobby-form", lobby: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#lobby-form", lobby: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/lobbies")

      html = render(index_live)
      assert html =~ "Lobby updated successfully"
      assert html =~ "some updated join_key"
    end

    test "deletes lobby in listing", %{conn: conn, lobby: lobby} do
      {:ok, index_live, _html} = live(conn, ~p"/lobbies")

      assert index_live |> element("#lobbies-#{lobby.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#lobbies-#{lobby.id}")
    end
  end

  describe "Show" do
    setup [:create_lobby]

    test "displays lobby", %{conn: conn, lobby: lobby} do
      {:ok, _show_live, html} = live(conn, ~p"/lobbies/#{lobby}")

      assert html =~ "Show Lobby"
      assert html =~ lobby.join_key
    end

    test "updates lobby and returns to show", %{conn: conn, lobby: lobby} do
      {:ok, show_live, _html} = live(conn, ~p"/lobbies/#{lobby}")

      assert {:ok, form_live, _} =
               show_live
               |> element("a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/lobbies/#{lobby}/edit?return_to=show")

      assert render(form_live) =~ "Edit Lobby"

      assert form_live
             |> form("#lobby-form", lobby: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, show_live, _html} =
               form_live
               |> form("#lobby-form", lobby: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/lobbies/#{lobby}")

      html = render(show_live)
      assert html =~ "Lobby updated successfully"
      assert html =~ "some updated join_key"
    end
  end
end
