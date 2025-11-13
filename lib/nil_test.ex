defmodule NilTest do
  defmodule A do
    def bar, do: "A bar"
  end

  defmodule B do
    def bar, do: "B bar"
  end

  def hello(key) do
    case get_mod(key) do
      nil -> {:error, "not found"}
      mod -> mod.bar()
    end
  end

  def get_mod(key) do
    case key do
      "a" -> A
      "b" -> B
      _ -> nil
    end
  end
end
