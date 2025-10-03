defmodule RockPaperScissors.ComputerTest do
  use ExUnit.Case
  alias RockPaperScissors.{Computer, Game}

  describe "make_choice/0" do
    test "returns a valid choice" do
      choice = Computer.make_choice()
      assert Game.valid_choice?(choice)
    end

    test "returns one of the three valid choices" do
      choice = Computer.make_choice()
      assert choice in [:rock, :paper, :scissors]
    end

    test "generates choices that vary over multiple calls" do
      # Run 20 times to get statistical variation
      choices =
        1..20
        |> Enum.map(fn _ -> Computer.make_choice() end)
        |> Enum.uniq()

      # Should have at least 2 different choices (statistically)
      # This could theoretically fail but extremely unlikely
      assert length(choices) >= 2
    end

    test "choice is an atom" do
      choice = Computer.make_choice()
      assert is_atom(choice)
    end
  end
end
