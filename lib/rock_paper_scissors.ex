defmodule RockPaperScissors do
  @moduledoc """
  Rock, Paper, Scissors game with score tracking
  """

  alias RockPaperScissors.CLI

  @doc """
  Starts the game
  """
  def play do
    CLI.start()
  end
end
