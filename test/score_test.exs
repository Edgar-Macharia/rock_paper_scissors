defmodule RockPaperScissors.ScoreTest do
  use ExUnit.Case
  alias RockPaperScissors.Score

  describe "new/0" do
    test "creates a new score with zeros" do
      score = Score.new()
      assert score.player == 0
      assert score.computer == 0
      assert score.ties == 0
    end
  end

  describe "update/2" do
    setup do
      {:ok, score: Score.new()}
    end

    test "increments player score on player win", %{score: score} do
      updated_score = Score.update(score, :player)
      assert updated_score.player == 1
      assert updated_score.computer == 0
      assert updated_score.ties == 0
    end

    test "increments computer score on computer win", %{score: score} do
      updated_score = Score.update(score, :computer)
      assert updated_score.player == 0
      assert updated_score.computer == 1
      assert updated_score.ties == 0
    end

    test "increments ties on tie", %{score: score} do
      updated_score = Score.update(score, :tie)
      assert updated_score.player == 0
      assert updated_score.computer == 0
      assert updated_score.ties == 1
    end

    test "can chain multiple updates", %{score: score} do
      updated_score =
        score
        |> Score.update(:player)
        |> Score.update(:player)
        |> Score.update(:computer)
        |> Score.update(:tie)

      assert updated_score.player == 2
      assert updated_score.computer == 1
      assert updated_score.ties == 1
    end
  end

  describe "total_rounds/1" do
    test "returns 0 for new score" do
      score = Score.new()
      assert Score.total_rounds(score) == 0
    end

    test "counts all rounds played" do
      score =
        Score.new()
        |> Score.update(:player)
        |> Score.update(:player)
        |> Score.update(:computer)
        |> Score.update(:tie)

      assert Score.total_rounds(score) == 4
    end

    test "returns correct total with only player wins" do
      score =
        Score.new()
        |> Score.update(:player)
        |> Score.update(:player)
        |> Score.update(:player)

      assert Score.total_rounds(score) == 3
    end
  end
end
