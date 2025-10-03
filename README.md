# 🎮 Rock, Paper, Scissors

A colorful, interactive command-line Rock, Paper, Scissors game built with Elixir. Play multiple rounds against the computer with score tracking and beautiful terminal colors!

## 📋 Table of Contents

* [Features](https://claude.ai/chat/9404d4b4-84e9-4201-b6f3-a7caf19eabe8#features)
* [Prerequisites](https://claude.ai/chat/9404d4b4-84e9-4201-b6f3-a7caf19eabe8#prerequisites)
* [Installation](https://claude.ai/chat/9404d4b4-84e9-4201-b6f3-a7caf19eabe8#installation)
* [Usage](https://claude.ai/chat/9404d4b4-84e9-4201-b6f3-a7caf19eabe8#usage)
* [Project Structure](https://claude.ai/chat/9404d4b4-84e9-4201-b6f3-a7caf19eabe8#project-structure)
* [Running Tests](https://claude.ai/chat/9404d4b4-84e9-4201-b6f3-a7caf19eabe8#running-tests)
* [Game Rules](https://claude.ai/chat/9404d4b4-84e9-4201-b6f3-a7caf19eabe8#game-rules)
* [Development](https://claude.ai/chat/9404d4b4-84e9-4201-b6f3-a7caf19eabe8#development)
* [Learning Resources](https://claude.ai/chat/9404d4b4-84e9-4201-b6f3-a7caf19eabe8#learning-resources)
* [License](https://claude.ai/chat/9404d4b4-84e9-4201-b6f3-a7caf19eabe8#license)

## ✨ Features

* 🎲 Play against computer AI
* 📊 Score tracking across multiple rounds
* 🎨 Colorful terminal output using ANSI colors
* ⌨️ Input validation and error handling
* 🔄 Play multiple rounds with persistent scores
* 🏆 Final winner determination
* ✅ Comprehensive test suite
* 📝 Well-documented code

## 🔧 Prerequisites

Before you begin, ensure you have the following installed:

* **Elixir** : Version 1.15 or higher
* **Erlang/OTP** : Version 26 or higher (installed automatically with Elixir)
* **macOS/Linux/Windows** : Any modern operating system
* **Terminal** : Command-line interface

### Check Your Installation

```bash
# Check Elixir version
elixir --version

# Check Erlang version
erl -version
```

## 📦 Installation

### Step 1: Clone the Repository

```bash
git clone https://github.com/yourusername/rock_paper_scissors.git
cd rock_paper_scissors
```

### Step 2: Install Dependencies

```bash
mix deps.get
```

### Step 3: Compile the Project

```bash
mix compile
```

## 🚀 Usage

### Method 1: Using IEx (Interactive Elixir)

```bash
# Start IEx with the project loaded
iex -S mix

# In the IEx shell, run:
RockPaperScissors.play()
```

### Method 2: Using a Script File

Create a file called `play.exs` in the project root:

```elixir
# play.exs
RockPaperScissors.play()
```

Then run:

```bash
elixir -S mix run play.exs
```

### Method 3: Using Mix Task (Optional)

You can create a custom Mix task for easier execution. Create `lib/mix/tasks/play.ex`:

```elixir
defmodule Mix.Tasks.Play do
  use Mix.Task

  @shortdoc "Starts the Rock, Paper, Scissors game"
  def run(_) do
    Mix.Task.run("app.start")
    RockPaperScissors.play()
  end
end
```

Then run:

```bash
mix play
```

## 🎮 How to Play

1. Start the game using one of the methods above
2. When prompted, enter your choice:
   * Type `rock`, `paper`, or `scissors`
   * Or use shortcuts: `r`, `p`, or `s`
3. The computer will make its choice
4. See the round result and updated scores
5. Choose to play another round or quit
6. View final results when you finish

### Example Game Session

```
🎮 Welcome to Rock, Paper, Scissors!
========================================

Your choice (rock/paper/scissors): rock

You chose: rock
Computer chose: scissors
🎉 You win this round!

Current Score:
  Player: 1 | Computer: 0 | Ties: 0
  Total Rounds: 1

Play another round? (y/n): y

Your choice (rock/paper/scissors): paper

You chose: paper
Computer chose: paper
🤝 It's a tie!

Current Score:
  Player: 1 | Computer: 0 | Ties: 1
  Total Rounds: 2

Play another round? (y/n): n

🏆 Final Results
========================================

Current Score:
  Player: 1 | Computer: 0 | Ties: 1
  Total Rounds: 2

🎊 You are the champion!

Thanks for playing!
```

## 📁 Project Structure

```
rock_paper_scissors/
├── README.md                    # This file
├── mix.exs                      # Project configuration
├── .formatter.exs               # Code formatting rules
├── .gitignore                   # Git ignore patterns
├── lib/
│   ├── rock_paper_scissors.ex   # Main entry point
│   ├── game.ex                  # Core game logic
│   ├── player.ex                # Player input handling
│   ├── computer.ex              # Computer AI
│   ├── score.ex                 # Score tracking
│   └── cli.ex                   # Command-line interface
└── test/
    ├── test_helper.exs          # Test configuration
    ├── rock_paper_scissors_test.exs
    ├── game_test.exs
    ├── player_test.exs
    ├── computer_test.exs
    └── score_test.exs
```

### Module Descriptions

#### `RockPaperScissors`

Main entry point for the application. Provides the `play/0` function to start the game.

#### `RockPaperScissors.Game`

Contains core game logic:

* Valid choices definition
* Winner determination using pattern matching
* Input validation

#### `RockPaperScissors.Player`

Handles player interactions:

* Getting user input
* Parsing and validating choices
* Support for shortcuts (r, p, s)

#### `RockPaperScissors.Computer`

Generates random computer choices using Erlang's `:rand` module.

#### `RockPaperScissors.Score`

Manages game state:

* Score tracking (player, computer, ties)
* Score updates
* Total rounds calculation

#### `RockPaperScissors.CLI`

User interface layer:

* Game loop management
* Colorful output using `IO.ANSI`
* Round results display
* Final results summary

## 🧪 Running Tests

### Run All Tests

```bash
mix test
```

### Run Tests with Detailed Output

```bash
mix test --trace
```

### Run a Specific Test File

```bash
mix test test/game_test.exs
```

### Run Tests with Coverage Report

```bash
mix test --cover
```

Example output:

```
Generating cover results ...

Percentage | Module
-----------|--------------------------
   100.00% | RockPaperScissors
   100.00% | RockPaperScissors.Computer
   100.00% | RockPaperScissors.Game
    92.31% | RockPaperScissors.Player
   100.00% | RockPaperScissors.Score
-----------|--------------------------
    79.41% | Total

41 tests, 0 failures
```

### Test Coverage

The project includes comprehensive tests for:

* ✅ Game logic and winner determination (13 tests)
* ✅ Score tracking and updates (9 tests)
* ✅ Computer move generation (4 tests)
* ✅ Player input parsing (10 tests)
* ✅ Main module structure (5 tests)

**Total: 41 tests**

## 🎲 Game Rules

### Winning Conditions

* 🪨 **Rock** beats **Scissors** (Rock crushes Scissors)
* 📄 **Paper** beats **Rock** (Paper covers Rock)
* ✂️ **Scissors** beats **Paper** (Scissors cut Paper)

### Scoring

* Player wins: +1 to Player score
* Computer wins: +1 to Computer score
* Tie: +1 to Ties count
* Play as many rounds as you want
* Final winner is determined by who has more wins

## 💻 Development

### Code Formatting

Format your code using:

```bash
mix format
```

### Generate Documentation

Generate HTML documentation:

```bash
mix docs
```

Then open `doc/index.html` in your browser.

### Interactive Development

Use IEx for interactive development:

```bash
iex -S mix

# Reload after making changes
iex> recompile()
```

### Adding New Features

The modular structure makes it easy to extend:

1. **Add new game modes** : Modify `Game` module
2. **Change computer AI** : Update `Computer` module
3. **Add statistics** : Extend `Score` module
4. **Improve UI** : Enhance `CLI` module

## 📖 Learning Resources

### Elixir Resources

* [Official Elixir Documentation](https://elixir-lang.org/docs.html)
* [Elixir School](https://elixirschool.com/)
* [Exercism Elixir Track](https://exercism.org/tracks/elixir)

### Key Concepts Used in This Project

* **Pattern Matching** : Used extensively in `Game.determine_winner/2`
* **Structs** : Score tracking with `%Score{}`
* **Atoms** : Representing choices (`:rock`, `:paper`, `:scissors`)
* **Pipe Operator** : Chaining operations in `Player.parse_input/1`
* **Recursion** : Game loop in `CLI.play_game/1`
* **Module Attributes** : Constants like `@choices`
* **Guards** : Input validation with `when` clauses

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Run tests (`mix test`)
5. Format code (`mix format`)
6. Commit changes (`git commit -m 'Add amazing feature'`)
7. Push to branch (`git push origin feature/amazing-feature`)
8. Open a Pull Request

## 🐛 Known Issues

* None at this time! 🎉

## 📝 License

This project is open source and available under the MIT License.

## 👤 Author

**Edgar Macharia**

* GitHub: [@Edgar-Macharia](https://github.com/Edgar-Macharia)

## 🙏 Acknowledgments

* Built as part of Moringa AI Capstone Project
* Thanks to the Elixir community for excellent documentation
* Inspired by the classic Rock, Paper, Scissors game
