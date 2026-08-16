defmodule PruebaWeb.PageController do
  use PruebaWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
