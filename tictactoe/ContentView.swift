//Name: tic-tac-toe(ContentView.swift)
//Description: The game Tic Tac Toe!
//Author: Ford Collins, Dominic Mauretti, Gideon Kobea
//Date: 4-9-2025
//Usage: View through ContentView or command R or go to Product -> run
//CITATION LIST BELOW:
//Game class ideas from: https://www.youtube.com/watch?v=dK6gJw4-NCo
//Image: https://www.youtube.com/watch?v=oA7Hp0OcrBA
//- .resizeable(): (above link)
//- .aspectRatio(contentMode: .fit): (above link)
//- .frame(width, height): https://developer.apple.com/documentation/swiftui/view/frame(width:height:alignment:)
//- .position(x,y): https://developer.apple.com/documentation/swiftui/view/position(x:y:)
//
//Button: https://www.rootstrap.com/blog/swiftui-button-a-complete-tutorial
//- .buttonStyle(.borderedProminent): (above link)
//- .controlSize(.large): (above link)
//- .font(.largeTitle): (above link)
//- .disabled(bool): https://developer.apple.com/documentation/swiftui/view/disabled(_:)
//
//Apple Developer Website
//- .toggle(): https://developer.apple.com/documentation/swift/bool/toggle()
//- ZStack: https://developer.apple.com/documentation/swiftui/building-layouts-with-stack-views
//- ForEach, Identifiable, Pieces and Buttons Structs/Arrays: https://developer.apple.com/documentation/swiftui/foreach
//- @State: https://developer.apple.com/documentation/swiftui/state
//- View: https://developer.apple.com/documentation/swiftui/view
//- firstIndex(where:): https://developer.apple.com/documentation/swift/array/firstindex(where:)]
//- .map{}: https://developer.apple.com/documentation/swift/sequence/map(_:)

import SwiftUI

class Game {
    //Board to keep track of the game as it is played on the UI
    private(set) var board: [[String]] = [["_", "_", "_"],
                                          ["_", "_", "_"],
                                          ["_", "_", "_"]]
    //Keep track of the moves to see if tie or not
    private var moves_count: Int = 0
    
    //Update board and number of moves
    func make_move(row: Int, col: Int, symbol: String) -> Void {
        board[row][col] = symbol
        moves_count += 1
    }
    
    //Check for win by looking at horizontals, verticals, and diagonals of the same symbol
    func check_win(for symbol: String) -> Bool {
        for i in 0..<3 {
            let rowWin = board[i][0] == symbol && board[i][1] == symbol && board[i][2] == symbol
            let colWin = board[0][i] == symbol && board[1][i] == symbol && board[2][i] == symbol
            
            if rowWin || colWin {
                return true
            }
        }
        let first_diagonal = board[0][0] == symbol && board[1][1] == symbol && board[2][2] == symbol
        let second_diagonal = board[0][2] == symbol && board[1][1] == symbol && board[2][0] == symbol
        
        return first_diagonal || second_diagonal
    }
    
    //Check for draw by seeing if a board full of moves has been used
    func is_draw() -> Bool {
        return moves_count == 9
    }
}

//Outline for a piece object that holds the information for each square of the board
struct single_piece: Identifiable {
    let id = UUID()
    var checker: Bool
    var image: String
    let name: String
    let x: CGFloat
    let y: CGFloat
}

//Outline for a button object that holds the information for each button on UI
struct single_button: Identifiable {
    let id = UUID()
    let checker_id: Int
    let name: String
    let x: CGFloat
    let y: CGFloat
    let row: Int
    let col: Int
}


struct ContentView: View {
    //Initial information for each location on the board
    @State var pieces: [single_piece] = [
        single_piece(checker: false, image: "", name: "top left", x:75, y:75),
        single_piece(checker: false, image: "", name: "top mid", x:193, y:75),
        single_piece(checker: false, image: "", name: "top right", x:315, y:75),
        single_piece(checker: false, image: "", name: "mid left", x:75, y:200),
        single_piece(checker: false, image: "", name: "mid mid", x:193, y:200),
        single_piece(checker: false, image: "", name: "mid right", x:315, y:200),
        single_piece(checker: false, image: "", name: "bottom left", x:75, y:315),
        single_piece(checker: false, image: "", name: "bottom mid", x:193, y:315),
        single_piece(checker: false, image: "", name: "bottom right", x:315, y:315)
    ]
    //Initial information for each button that corresponds to a location on the board
    @State var buttons: [single_button] = [
        single_button(checker_id: 0, name: "top left", x:75, y:600, row:0, col:0),
        single_button(checker_id: 1, name: "top mid", x:200, y:600, row:0, col:1),
        single_button(checker_id: 2, name: "top right", x:325, y:600, row:0, col:2),
        single_button(checker_id: 3, name: "mid left", x:75, y:650, row:1, col:0),
        single_button(checker_id: 4, name: "mid mid", x:200, y:650, row:1, col:1),
        single_button(checker_id: 5, name: "mid right", x:325, y:650, row:1, col:2),
        single_button(checker_id: 6, name: "bottom left", x:75, y:700, row:2, col:0),
        single_button(checker_id: 7, name: "bottom mid", x:200, y:700, row:2, col:1),
        single_button(checker_id: 8, name: "bottom right", x:325, y:700, row:2, col:2)
    ]
    
    //The game always starts by having X go first
    @State var image = "x_image"
    @State var value = "X"
    //Bools for disabling the X/O buttons and the board buttons
    @State var disable = false
    @State var button_disable = [false,false,false,false,false,false,false,false,false]
    //Create a game object to keep track of the game data and check for a winner/tie
    @State var game = Game()
    
    //Reset all variables and the array of piece objects to start a new game
    func reset() -> Void {
        image = "x_image"
        value = "X"
        disable = false
        button_disable = [false,false,false,false,false,false,false,false,false]
        game = Game()
        
        pieces = pieces.map {
            var piece = $0
            piece.checker = false
            piece.image = ""
            return piece
        }
    }
    
    var body: some View {
        //Use ZStack to place Buttons/imgages on top of one another in the order they are shown
        ZStack {
            //Show the game board
            Image("board")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .position(x:200, y:200)
            //Show the X/Os that have been played on the board
            ForEach(pieces) { piece in
                if (piece.checker) {
                    Image(piece.image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width:80, height:80)
                        .position(x:piece.x, y:piece.y)
                }
            }
            //Show each button on the UI, disabling buttons of locations that are already taken as well as disabling one of the players so they have to take turns
            //Also updating the corresponding piece object so that the image is shown on the board
            ForEach(buttons) { button in
                Button(button.name) {
                    if let index = pieces.firstIndex(where: { $0.name == button.name }) {
                        pieces[index].checker = true
                        pieces[index].image = image
                    }
                    game.make_move(row: button.row, col: button.col, symbol: value)
                    disable.toggle()
                    if value == "X" {
                        image = "circle"
                        value = "O"
                    }
                    else {
                        image = "x_image"
                        value = "X"
                    }
                    button_disable[button.checker_id] = true
                }
                .position(x:button.x, y:button.y)
                .buttonStyle(.borderedProminent)
                .disabled(button_disable[button.checker_id])
            }
            
            //Press for an X to be place
            Button("X") {
                image = "x_image"
                value = "X"
            }
            .disabled(disable)
            .position(x:100, y:500)
            .buttonStyle(.borderedProminent)
            .font(.largeTitle)
            .controlSize(.large)
            
            //Press for an O to be place
            Button("O") {
                image = "circle"
                value = "O"
            }
            .disabled(!disable)
            .position(x:300, y:500)
            .buttonStyle(.borderedProminent)
            .font(.largeTitle)
            .controlSize(.large)
            
            //Check if the game has ended
            //Cover game with white background to show it has finished
            if game.check_win(for: "X") {
                Text("GAME OVER ... X WINS")
                    .font(.largeTitle)
                    .position(x:200, y:425)
                    .background(Color.white)
            }
            else if game.check_win(for: "O") {
                Text("GAME OVER ... O WINS")
                    .font(.largeTitle)
                    .position(x:200, y:425)
                    .background(Color.white)
            }
            else if game.is_draw() {
                Text("GAME OVER ... DRAW")
                    .font(.largeTitle)
                    .position(x:200, y:425)
                    .background(Color.white)
            }
            
            //Allows the user to reset the game at anytime
            //When a game ends, the screen turns white but leaves the reset button available still
            Button("Reset") {
                reset()
            }
            .position(x:200, y:775)
            .buttonStyle(.borderedProminent)
            .font(.largeTitle)
        }
        .background(Color.gray.opacity(0.3))
    }
}

#Preview {
    ContentView()
}
