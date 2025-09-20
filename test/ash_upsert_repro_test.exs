defmodule AshUpsertReproTest do
  use ExUnit.Case

  alias AshUpsertRepro.Demo.MyResource

  test "greets the world" do
    id = Ash.UUID.generate()
    {:ok, _record} = Ash.create(MyResource, %{id: id, name: "John"}, action: :create_new)

    # this fails, it actually returns `{:ok, record}`
    assert {:error, _} =
             Ash.create(MyResource, %{id: id, name: "Jane"}, action: :create_new_buggy)

    # this works as expected
    assert {:error, _} = Ash.create(MyResource, %{id: id, name: "Bob"}, action: :create_new)
  end
end
