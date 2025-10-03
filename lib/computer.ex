defmodule RockPaperScissors.Computer do
  @moduledoc """
  Handles computer's move generation
  """

  alias RockPaperScissors.Game

  @doc """
  Generates a random choice for the computer
  """
  def make_choice do
    Game.choices()
    |> Enum.random()
  end
end
