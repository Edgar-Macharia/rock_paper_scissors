defmodule RockPaperScissors.Score do
  @moduledoc """
  Manages game score tracking
  """

  defstruct player: 0, computer: 0, ties: 0

  @doc """
  Creates a new score struct
  """
  def new do
    %__MODULE__{player: 0, computer: 0, ties: 0}
  end

  @doc """
  Updates score based on round result
  """
  def update(%__MODULE__{} = score, :player) do
    %{score | player: score.player + 1}
  end

  def update(%__MODULE__{} = score, :computer) do
    %{score | computer: score.computer + 1}
  end

  def update(%__MODULE__{} = score, :tie) do
    %{score | ties: score.ties + 1}
  end

  @doc """
  Returns total rounds played
  """
  def total_rounds(%__MODULE__{} = score) do
    score.player + score.computer + score.ties
  end
end
