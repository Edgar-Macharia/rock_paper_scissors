defmodule RockPaperScissors.GameTest do
  use ExUnit.Case
  alias RockPaperScissors.Game

  describe "choices/0" do
    test "returns list of valid choices" do
      assert Game.choices() == [:rock, :paper, :scissors]
    end

    test "contains exactly 3 choices" do
      assert length(Game.choices()) == 3
    end
  end

  describe "determine_winner/2" do
    test "rock beats scissors" do
      assert Game.determine_winner(:rock, :scissors) == :player
    end

    test "paper beats rock" do
      assert Game.determine_winner(:paper, :rock) == :player
    end

    test "scissors beats paper" do
      assert Game.determine_winner(:scissors, :paper) == :player
    end

    test "scissors loses to rock" do
      assert Game.determine_winner(:scissors, :rock) == :computer
    end

    test "rock loses to paper" do
      assert Game.determine_winner(:rock, :paper) == :computer
    end

    test "paper loses to scissors" do
      assert Game.determine_winner(:paper, :scissors) == :computer
    end

    test "same choices result in tie - rock" do
      assert Game.determine_winner(:rock, :rock) == :tie
    end

    test "same choices result in tie - paper" do
      assert Game.determine_winner(:paper, :paper) == :tie
    end

    test "same choices result in tie - scissors" do
      assert Game.determine_winner(:scissors, :scissors) == :tie
    end
  end

  describe "valid_choice?/1" do
    test "rock is valid" do
      assert Game.valid_choice?(:rock) == true
    end

    test "paper is valid" do
      assert Game.valid_choice?(:paper) == true
    end

    test "scissors is valid" do
      assert Game.valid_choice?(:scissors) == true
    end

    test "invalid choice returns false" do
      assert Game.valid_choice?(:lizard) == false
    end

    test "nil is invalid" do
      assert Game.valid_choice?(nil) == false
    end

    test "string is invalid" do
      assert Game.valid_choice?("rock") == false
    end
  end
end
