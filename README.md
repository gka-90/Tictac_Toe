# Tictac_Toe
Tic Tac Toe — SwiftUI

An interactive Tic Tac Toe game built with Swift and SwiftUI, featuring real-time updates, win/tie detection, smooth UI interactions, and a clean separation between game logic and the user interface.

Features

SwiftUI Interface
Built using ZStack, VStack, LazyVGrid, ForEach, and state-driven UI components.

Custom Game Logic
A dedicated Game class handles:

move validation

tracking board state

win detection

tie/draw detection

State Management
Game state uses @State and @StateObject to update the UI in real time.

Reset Functionality
Users can reset the board and begin a new game without restarting the app.

Project Structure
TicTacToe/
├── TicTacToeApp.swift      # Entry point of the app
├── ContentView.swift       # UI layout & interactive grid
├── Game.swift              # Core game logic (win detection, board state, etc.)
└── Assets/                 # App icons & assets

How to Run the Project
Prerequisites

Make sure you have:

macOS (Ventura or later recommended)

Xcode 15+

SwiftUI support (included with Xcode)

1. Clone the Repository
git clone https://github.com/gka-90/Tictac_Toe
cd Tictac_Toe

2. Open the Project in Xcode
open TicTacToe.xcodeproj


or open Xcode → File → Open… → select the project folder.

3. Build & Run

Select an iOS Simulator (e.g., iPhone 15, iPhone 14, etc.)

Press ⌘ + R to run, or click the Run button in Xcode’s toolbar.

The game will launch in the simulator immediately.

How to Play

Tap on any empty tile to place an X or O, alternating turns.

The game automatically checks for:

three in a row (horizontal, vertical, or diagonal)

draw (board full without a winner)

Tap Reset to start a new round.

Technologies Used

Swift

SwiftUI

MVVM-style structure

State & reactive UI patterns

License

MIT License. Feel free to modify and build upon the project.

If you want:
 a more advanced README (badges, GIFs, architecture diagrams)
 a step-by-step explanation of the code
 a version tailored for a resume/portfolio showcase

Just tell me.
