defmodule PruebaWeb.RoleLiveTest do
  use PruebaWeb.ConnCase

  import Phoenix.LiveViewTest
  import Prueba.AccountsFixtures

  @create_attrs %{role_name: "some role_name"}
  @update_attrs %{role_name: "some updated role_name"}
  @invalid_attrs %{role_name: nil}
  defp create_role(_) do
    role = role_fixture()

    %{role: role}
  end

  describe "Index" do
    setup [:create_role]

    test "lists all roles", %{conn: conn, role: role} do
      {:ok, _index_live, html} = live(conn, ~p"/roles")

      assert html =~ "Listing Roles"
      assert html =~ role.role_name
    end

    test "saves new role", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/roles")

      assert {:ok, form_live, _} =
               index_live
               |> element("a", "New Role")
               |> render_click()
               |> follow_redirect(conn, ~p"/roles/new")

      assert render(form_live) =~ "New Role"

      assert form_live
             |> form("#role-form", role: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#role-form", role: @create_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/roles")

      html = render(index_live)
      assert html =~ "Role created successfully"
      assert html =~ "some role_name"
    end

    test "updates role in listing", %{conn: conn, role: role} do
      {:ok, index_live, _html} = live(conn, ~p"/roles")

      assert {:ok, form_live, _html} =
               index_live
               |> element("#roles-#{role.id} a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/roles/#{role}/edit")

      assert render(form_live) =~ "Edit Role"

      assert form_live
             |> form("#role-form", role: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#role-form", role: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/roles")

      html = render(index_live)
      assert html =~ "Role updated successfully"
      assert html =~ "some updated role_name"
    end

    test "deletes role in listing", %{conn: conn, role: role} do
      {:ok, index_live, _html} = live(conn, ~p"/roles")

      assert index_live |> element("#roles-#{role.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#roles-#{role.id}")
    end
  end

  describe "Show" do
    setup [:create_role]

    test "displays role", %{conn: conn, role: role} do
      {:ok, _show_live, html} = live(conn, ~p"/roles/#{role}")

      assert html =~ "Show Role"
      assert html =~ role.role_name
    end

    test "updates role and returns to show", %{conn: conn, role: role} do
      {:ok, show_live, _html} = live(conn, ~p"/roles/#{role}")

      assert {:ok, form_live, _} =
               show_live
               |> element("a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/roles/#{role}/edit?return_to=show")

      assert render(form_live) =~ "Edit Role"

      assert form_live
             |> form("#role-form", role: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, show_live, _html} =
               form_live
               |> form("#role-form", role: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/roles/#{role}")

      html = render(show_live)
      assert html =~ "Role updated successfully"
      assert html =~ "some updated role_name"
    end
  end
end
