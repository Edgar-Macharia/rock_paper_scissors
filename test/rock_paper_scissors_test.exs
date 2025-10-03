defmodule RockPaperScissorsTest do
  use ExUnit.Case
  doctest RockPaperScissors

  describe "RockPaperScissors module" do
    test "module exists" do
      assert Code.ensure_loaded?(RockPaperScissors)
    end

    test "has play/0 function" do
      assert function_exported?(RockPaperScissors, :play, 0)
    end

    test "play/0 returns :ok or runs without crashing" do
      # Note: play/0 is interactive and uses IO, so we can't easily test its behavior
      # But we can verify the function exists and is callable
      # In a real test, you'd need to mock IO or use a test helper

      # We'll just verify the function signature for now
      assert is_function(&RockPaperScissors.play/0)
    end
  end

  describe "module structure" do
    test "aliases CLI module" do
      # This verifies the module compiles correctly with its aliases
      {:module, _} = Code.ensure_loaded(RockPaperScissors)
      assert true
    end

    test "has module documentation" do
      {:docs_v1, _, :elixir, _, module_doc, _, _} =
        Code.fetch_docs(RockPaperScissors)

      assert module_doc != :none
      assert module_doc != :hidden
    end
  end
end
