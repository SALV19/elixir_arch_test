defmodule PruebaWeb.Router do
  use PruebaWeb, :router

  import PruebaWeb.UserAuth

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {PruebaWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
    plug :fetch_current_scope_for_user
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  # Other scopes may use custom stacks.
  # scope "/api", PruebaWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:prueba, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: PruebaWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end

  ## Authentication routes

  scope "/", PruebaWeb do
    pipe_through [:browser, :require_authenticated_user]

    live_session :require_authenticated_user,
      on_mount: [{PruebaWeb.UserAuth, :require_authenticated}] do
      live "/", LobbyLive.Join

      live "/users/settings", UserLive.Settings, :edit
      live "/users/settings/confirm-email/:token", UserLive.Settings, :confirm_email
    end

    post "/users/update-password", UserSessionController, :update_password
  end

  scope "/", PruebaWeb do
    pipe_through [:browser]

    live_session :teacher,
      on_mount: [
        {PruebaWeb.UserAuth, :mount_current_scope},
        {PruebaWeb.UserAuth, :teacher}
      ] do
      live "/lobbies/new", LobbyLive.Form, :new
    end
  end

  scope "/", PruebaWeb do
    pipe_through [:browser]

    live_session :current_user,
      on_mount: [{PruebaWeb.UserAuth, :mount_current_scope}] do
      live "/users/register", UserLive.Registration, :new
      live "/users/log-in", UserLive.Login, :new
      live "/users/log-in/:token", UserLive.Confirmation, :new

      live "/roles", RoleLive.Index, :index
      live "/roles/new", RoleLive.Form, :new
      live "/roles/:id", RoleLive.Show, :show
      live "/roles/:id/edit", RoleLive.Form, :edit

      live "/games", GameLive.Index, :index
      live "/games/new", GameLive.Form, :new
      live "/games/:id", GameLive.Show, :show
      live "/games/:id/edit", GameLive.Form, :edit

      live "/lobbies", LobbyLive.Index, :index
      live "/lobbies/:id", LobbyLive.Show, :show
      live "/lobbies/:id/edit", LobbyLive.Form, :edit
    end

    post "/users/log-in", UserSessionController, :create
    delete "/users/log-out", UserSessionController, :delete
  end

  scope "/api", PruebaWeb do
    pipe_through [:api]

    get "/lobbies", LobbyController, :index
  end
end
