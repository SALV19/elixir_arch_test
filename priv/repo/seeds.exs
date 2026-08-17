# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     Prueba.Repo.insert!(%Prueba.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.
alias Prueba.Accounts

Accounts.create_role(%{role_name: "student"})
Accounts.create_role(%{role_name: "teacher"})
Accounts.create_role(%{role_name: "admin"})
