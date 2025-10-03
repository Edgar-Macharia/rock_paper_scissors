defmodule RockPaperScissors.Game do
  @moduledoc """
  Core game logic for Rock, Paper, Scissors
  """

  @choices [:rock, :paper, :scissors]

  @doc """
  Returns list of valid choices
  """
  def choices, do: @choices

  @doc """
  Determines the winner between player and computer choices
  Returns :player, :computer, or :tie
  """
  def determine_winner(player_choice, computer_choice) do
    cond do
      player_choice == computer_choice ->
        :tie

      wins?(player_choice, computer_choice) ->
        :player

      true ->
        :computer
    end
  end

  # Pattern matching for winning conditions
  defp wins?(:rock, :scissors), do: true
  defp wins?(:paper, :rock), do: true
  defp wins?(:scissors, :paper), do: true
  defp wins?(_, _), do: false

  @doc """
  Validates if a choice is valid
  """
  def valid_choice?(choice) when choice in @choices, do: true
  def valid_choice?(_), do: false
end
