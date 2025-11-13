defmodule NilTestTest do
  use ExUnit.Case
  doctest NilTest

  test "greets the world" do
    assert NilTest.hello() == :world
  end
end
