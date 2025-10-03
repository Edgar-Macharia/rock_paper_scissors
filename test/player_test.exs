defmodule RockPaperScissors.PlayerTest do
  use ExUnit.Case
  alias RockPaperScissors.Player

  describe "parse_input/1" do
    test "parses 'rock' correctly" do
      assert Player.parse_input("rock") == {:ok, :rock}
    end

    test "parses 'paper' correctly" do
      assert Player.parse_input("paper") == {:ok, :paper}
    end

    test "parses 'scissors' correctly" do
      assert Player.parse_input("scissors") == {:ok, :scissors}
    end

    test "parses shorthand 'r' as rock" do
      assert Player.parse_input("r") == {:ok, :rock}
    end

    test "parses shorthand 'p' as paper" do
      assert Player.parse_input("p") == {:ok, :paper}
    end

    test "parses shorthand 's' as scissors" do
      assert Player.parse_input("s") == {:ok, :scissors}
    end

    test "handles uppercase input" do
      assert Player.parse_input("ROCK") == {:ok, :rock}
      assert Player.parse_input("Paper") == {:ok, :paper}
    end

    test "handles input with whitespace" do
      assert Player.parse_input("  rock  \n") == {:ok, :rock}
    end

    test "returns error for invalid input" do
      assert {:error, _} = Player.parse_input("invalid")
    end

    test "returns error for empty input" do
      assert {:error, _} = Player.parse_input("")
    end

    test "returns error with descriptive message" do
      {:error, message} = Player.parse_input("lizard")
      assert message =~ "Invalid choice"
      assert message =~ "lizard"
    end
  end
end
