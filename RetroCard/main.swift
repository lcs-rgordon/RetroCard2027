// Retro Card starter.
// Every row of the picture is built by code, one character at a time.
// The function character(row:column:) decides each character by asking each
// layer in turn. You add your own layers there.

// MARK: - Card size

// How many columns wide the card is, border included.
// Column 0 is the left border. Column 49 is the right border.
let cardWidth: Int = 50

// How many rows the picture has, border included.
// Row 0 is the top border. Row 19 is the line under the picture.
// You may draw on rows 1 to 18 and columns 1 to 48.
let pictureHeight: Int = 20

// Change this to true to print row and column numbers around the card.
let showRuler: Bool = false

// Note: a function may read a constant made at the top of this file, such as
// cardWidth. That is why the functions below can use cardWidth and pictureHeight.

// MARK: - Places

// One place on the card.
struct Place {

    // MARK: - Stored properties

    // The row, counting down from 0 at the top border.
    let row: Int

    // The column, counting across from 0 at the left border.
    let column: Int
}

// ADD YOUR LISTS OF PLACES HERE.
// For example, two places for flowers:
// let flowers: [Place] = [Place(row: 15, column: 6), Place(row: 15, column: 20)]

// MARK: - Layers

// Says whether a place is on the border of the picture.
// row and column are the place on the card being decided.
func isBorder(row: Int, column: Int) -> Bool {
    return row == 0 || row == pictureHeight - 1 || column == 0 || column == cardWidth - 1
}

// Gives back the border character: + at a corner, - at the top and bottom, | at the sides.
// row and column are a place on the border.
func borderCharacter(row: Int, column: Int) -> String {
    let isTopOrBottom: Bool = row == 0 || row == pictureHeight - 1
    let isSide: Bool = column == 0 || column == cardWidth - 1
    if isTopOrBottom && isSide {
        return "+"
    } else if isTopOrBottom {
        return "-"
    } else {
        return "|"
    }
}

// EXAMPLE LAYER: the ground.
// Says whether a place is on the ground: rows 16 to 18, at the bottom of the picture.
// row is the row on the card being decided.
func isGround(row: Int) -> Bool {
    return row >= 16 && row <= 18
}

// ADD YOUR LAYER FUNCTIONS HERE.
// Each layer is a function that gives back true or false, like isGround above.
// Then add two lines for it in character(row:column:), below.

// ADD YOUR FUNCTION THAT TAKES A LIST HERE.
// For example, a function that takes your list of places and gives back a count.

// MARK: - Deciding each character

// Gives back the character at one place on the picture.
// The layers are asked in order: the first one that is true is the one you see,
// so a layer higher in this list is in front of the layers below it.
// row and column are the place on the card being decided.
func character(row: Int, column: Int) -> String {
    if isBorder(row: row, column: column) {
        return borderCharacter(row: row, column: column)

    // ADD YOUR LAYERS HERE, front layer first.
    // Each layer is two lines, like the two lines for the ground below.
    // For example, for a layer of flowers drawn with *:
    // } else if isFlower(row: row, column: column) {
    //     return "*"

    } else if isGround(row: row) {
        return "▓"
    } else {
        return " "
    }
}

// MARK: - Building one row

// Gives back one whole row of the picture, one character at a time.
// rowNumber is the row being built, counting down from 0 at the top.
func buildRow(rowNumber: Int) -> String {
    var row: String = ""
    var column: Int = 0
    while column < cardWidth {
        row += character(row: rowNumber, column: column)
        column += 1
    }
    return row
}

// MARK: - Greeting

// One line of the greeting, centred inside the frame. (No need to change.)
struct GreetingLine {

    // MARK: - Stored properties

    // The words on this line. Use "" for a blank line.
    let text: String

    // MARK: - Computed properties

    // The line with spaces on both sides, so the words sit in the middle,
    // and a side of the frame at each end.
    // text.count is the number of characters in text, the same word as count on a list.
    var framedText: String {
        let insideWidth: Int = cardWidth - 2
        let leftSpaces: Int = (insideWidth - text.count) / 2
        var line: String = "|"
        var used: Int = 0
        while used < leftSpaces {
            line += " "
            used += 1
        }
        line += text
        used += text.count
        while used < insideWidth {
            line += " "
            used += 1
        }
        return line + "|"
    }
}

// CHANGE THE GREETING HERE. Keep each line to 48 characters or fewer.
// A longer line makes its row wider than the card, so the right side of the
// frame is no longer straight.
let greeting: [GreetingLine] = [
    GreetingLine(text: ""),
    GreetingLine(text: "Best wishes!"),
    GreetingLine(text: "")
]

// MARK: - Building the card (no need to change)

var card: [String] = []

// Build the picture, one row at a time, until it is tall enough.
while card.count < pictureHeight {
    card.append(buildRow(rowNumber: card.count))
}

// Add each line of the greeting below the picture.
for line in greeting {
    card.append(line.framedText)
}

// The bottom edge of the card looks the same as the top edge, row 0.
card.append(card[0])

// MARK: - Ruler (no need to change)

// The digits 0 to 9, used to write row and column numbers.
let digits: [String] = ["0", "1", "2", "3", "4", "5", "6", "7", "8", "9"]

// Gives back a line with one digit above each column of the card.
// tens is true for the tens digit of each column number, false for the ones digit.
func rulerLine(tens: Bool) -> String {
    var line: String = "    "
    var column: Int = 0
    while column < cardWidth {
        if tens {
            line += digits[column / 10]
        } else {
            line += digits[column % 10]
        }
        column += 1
    }
    return line
}

// Gives back the row number to print at the start of a line, then a space.
// Lines below the picture get spaces instead of a number.
// lineNumber is the index of the line in the card.
func rowLabel(lineNumber: Int) -> String {
    if lineNumber >= pictureHeight {
        return "    "
    } else if lineNumber < 10 {
        return "  " + digits[lineNumber] + " "
    } else {
        return " " + digits[lineNumber / 10] + digits[lineNumber % 10] + " "
    }
}

// MARK: - Printing the card (no need to change)

if showRuler {
    print(rulerLine(tens: true))
    print(rulerLine(tens: false))
}

var lineNumber: Int = 0
for line in card {
    if showRuler {
        print(rowLabel(lineNumber: lineNumber) + line)
    } else {
        print(line)
    }
    lineNumber += 1
}
