# Retro Card

Retro Card is a program that prints a card made of text, like a computer screen from long ago. The card is one colour, with no emoji: only letters, symbols, blocks, and lines. The task page lists the characters you can use.

Right now the card has a border, some ground at the bottom, and one line of greeting. The sky is empty. You will fill it with layers of your own.

## How to run the program

1. Open the project in Xcode. If you have just cloned your fork in Xcode, the project is already open.
2. Press **Command-R**, or click the triangle-shaped **Run** button.
3. The card prints in the console at the bottom of the Xcode window. If the bottom of the window is empty, choose **View > Debug Area > Show Debug Area**.

To read the code, click **main.swift** in the list of files on the left. It is inside the **RetroCard** folder. The whole program is in that one file. Read it from top to bottom.

## How the card is made

Every character in the picture is decided by one function, `character(row:column:)`. It asks each layer in turn: "Is this place part of you?" The first layer that says yes chooses the character. So a layer higher in the list is in front of the layers below it.

Each layer is a small function that gives back `true` or `false`. The example layer is `isGround(row:)`. It says yes for every place in rows 16 to 18.

## Three things to try

1. **Turn on the ruler.** Near the top of the file, change `let showRuler: Bool = false` to `true`. Run the program. Numbers now show every row and column. To find column 23, read the two digits above it from top to bottom: a `2` over a `3`. Turn the ruler off again before you hand in your card.
2. **Move the ground.** In `isGround(row:)`, change `16` to `12`. Run the program. What changed? Change it back when you are done.
3. **Change the greeting.** Find `CHANGE THE GREETING HERE`. Change `"Best wishes!"` to your own words. Keep each line to 48 characters or fewer. A longer line makes its row wider than the card, so the right side of the frame is no longer straight.

If something stops working, that is normal. Press **Command-Z** to undo your last change, or ask a classmate or me. Every programmer breaks things. It is how we learn.

## Light or Dark

The blocks `█ ▓ ▒ ░` print white on a Dark console and black on a Light one. Your card looks different in each. Choose one, and say which one in your README.

## Credits

I wrote this starter program for my ICS3U course at Lakefield College School.

When you make the card your own, add to this list. Name any AI tool you used and what you used it for. Name any code or ideas that came from somewhere else, and say where they came from.

- Starter program: Mr. Gordon, ICS3U
