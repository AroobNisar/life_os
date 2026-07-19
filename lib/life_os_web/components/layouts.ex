defmodule LifeOsWeb.Layouts do
  @moduledoc """
  This module holds different layouts used by your application.

  See the `layouts` directory for all templates available.
  The "root" layout is a skeleton rendered as part of the
  application router. The "app" layout is set as the default
  layout on both `use LifeOsWeb, :controller` and
  `use LifeOsWeb, :live_view`.
  """
  use LifeOsWeb, :html

  embed_templates "layouts/*"
end
