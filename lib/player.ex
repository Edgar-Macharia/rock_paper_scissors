defmodule RockPaperScissors.Player do
  @moduledoc """
  Handles player input and validation
  """

  alias RockPaperScissors.Game

  @doc """
  Gets player's choice from input
  Returns {:ok, choice} or {:error, reason}
  """
  def get_choice do
    IO.gets("\nYour choice (rock/paper/scissors): ")
    |> parse_input()
  end

  @doc """
  Parses and validates input string
  Public for testing purposes
  """
  def parse_input(input) do
    input
    |> String.trim()
    |> String.downcase()
    |> parse_choice()
  end

  # Parse and validate input
  defp parse_choice("rock"), do: {:ok, :rock}
  defp parse_choice("paper"), do: {:ok, :paper}
  defp parse_choice("scissors"), do: {:ok, :scissors}
  defp parse_choice("r"), do: {:ok, :rock}
  defp parse_choice("p"), do: {:ok, :paper}
  defp parse_choice("s"), do: {:ok, :scissors}
  defp parse_choice(invalid), do: {:error, "Invalid choice: #{invalid}"}
end
