# MTGCardFetcher

A Bash script that can take input from a given card and store it to a collection. Can also take the sum of values for efficient calculation.

## The Problem

I am a collector of Magic the Gathering cards and I don't have a place to store my collection or assess its value. While there are systems for digitally storing collections, none of them have stood out to me as particularly efficient or helpful, so I wanted to create something that I feel more comfortable using.

## How It Works

- Calls to the Scryfall API to find cards based off of set and set ID
- Stores the name of the card and its price in a given file
- Added functions for finding the total price of the collection

![System diagram](Diagram.png)

## Tech Stack

- **Language:** Bash
- **External tools:** curl, bc, sed, Scryfall API

## Setup

```bash
git clone https://github.com/cdyvig/MTGCardFetcher
cd MTGCardFetcher
touch YOUR_FILE.txt
./CardFetcher.sh YOUR_FILE.txt add SETCODE NUMBER EDITION
```

## Usage

```bash
./CardFetcher.sh YOUR_FILE.txt add khm 346 f //adds a borderless foil Mystic Reflection from Kaldheim
./CardFetcher.sh YOUR_FILE.txt add sld 446 //adds the Battle Bus from the Fortnite Secret Lair drop
./CardFetcher.sh YOUR_FILE.txt sum //returns the value of the file, with these two cards it should be ~$17
```

## Roadmap

- [ ] Storing sets in the text file to have more accurate pricing data (finding the price every time instead of using the price at the time of adding)
- [ ] Searching with just a card name instead of a set number
- [ ] Removing cards from the collection
- [ ] Pulling images from Scryfall

## Author

Charlie Dyvig <br>
[my github!](github.com/cdyvig)
