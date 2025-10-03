defmodule RockPaperScissors.CLI do
  @moduledoc """
  Command-line interface for the game
  """

  alias RockPaperScissors.{Game, Player, Computer, Score}

  @doc """
  Starts the game
  """
  def start do
    print_welcome()
    play_game(Score.new())
  end

  # Main game loop
  defp play_game(score) do
    case Player.get_choice() do
      {:ok, player_choice} ->
        computer_choice = Computer.make_choice()

        result = Game.determine_winner(player_choice, computer_choice)
        updated_score = Score.update(score, result)

        print_round_result(player_choice, computer_choice, result)
        print_score(updated_score)

        if play_again?() do
          play_game(updated_score)
        else
          print_final_results(updated_score)
        end

      {:error, reason} ->
        print_error(reason)
        play_game(score)
    end
  end

  # UI Functions with colors
  defp print_welcome do
    IO.puts("\n" <> IO.ANSI.cyan() <> IO.ANSI.bright() <>
            "🎮 Welcome to Rock, Paper, Scissors!" <> IO.ANSI.reset())
    IO.puts(IO.ANSI.yellow() <> String.duplicate("=", 40) <> IO.ANSI.reset())
  end

  defp print_round_result(player_choice, computer_choice, result) do
    IO.puts("\n" <> IO.ANSI.blue() <> "You chose: #{player_choice}" <> IO.ANSI.reset())
    IO.puts(IO.ANSI.magenta() <> "Computer chose: #{computer_choice}" <> IO.ANSI.reset())

    case result do
      :player ->
        IO.puts(IO.ANSI.green() <> IO.ANSI.bright() <>
                "🎉 You win this round!" <> IO.ANSI.reset())

      :computer ->
        IO.puts(IO.ANSI.red() <>
                "😞 Computer wins this round!" <> IO.ANSI.reset())

      :tie ->
        IO.puts(IO.ANSI.yellow() <>
                "🤝 It's a tie!" <> IO.ANSI.reset())
    end
  end

  defp print_score(score) do
    IO.puts("\n" <> IO.ANSI.cyan() <> "Current Score:" <> IO.ANSI.reset())
    IO.puts("  Player: #{IO.ANSI.green()}#{score.player}#{IO.ANSI.reset()} | " <>
            "Computer: #{IO.ANSI.red()}#{score.computer}#{IO.ANSI.reset()} | " <>
            "Ties: #{IO.ANSI.yellow()}#{score.ties}#{IO.ANSI.reset()}")
    IO.puts("  Total Rounds: #{Score.total_rounds(score)}")
  end

  defp print_error(message) do
    IO.puts(IO.ANSI.red() <> "❌ #{message}" <> IO.ANSI.reset())
    IO.puts("Please choose: rock, paper, or scissors (or r, p, s)")
  end

  defp print_final_results(score) do
    IO.puts("\n" <> IO.ANSI.cyan() <> IO.ANSI.bright() <>
            "🏆 Final Results" <> IO.ANSI.reset())
    IO.puts(IO.ANSI.yellow() <> String.duplicate("=", 40) <> IO.ANSI.reset())

    print_score(score)

    cond do
      score.player > score.computer ->
        IO.puts("\n" <> IO.ANSI.green() <> IO.ANSI.bright() <>
                "🎊 You are the champion!" <> IO.ANSI.reset())

      score.computer > score.player ->
        IO.puts("\n" <> IO.ANSI.red() <>
                "💻 Computer wins overall!" <> IO.ANSI.reset())

      true ->
        IO.puts("\n" <> IO.ANSI.yellow() <>
                "🤝 It's a draw!" <> IO.ANSI.reset())
    end

    IO.puts("\n" <> IO.ANSI.cyan() <> "Thanks for playing!" <> IO.ANSI.reset())
  end

  defp play_again? do
    IO.gets("\nPlay another round? (y/n): ")
    |> String.trim()
    |> String.downcase()
    |> case do
      "y" -> true
      "yes" -> true
      _ -> false
    end
  end
end
