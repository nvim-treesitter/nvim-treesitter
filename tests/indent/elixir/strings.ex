defmodule A do
  @moduledoc """
  Text

      iex> a

  - b
      - c
  """

  @doc ~S"""
  Text
    more
  """
  def foo do
    a = """
      text
    more #{b}
    """

    ~H"""
    <div>
      <p>
        text
      </p>
    </div>
    """
  end
end
