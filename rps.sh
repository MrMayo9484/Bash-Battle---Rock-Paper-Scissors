
#!/bin/bash

# Rockpaper scissors

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[0;33m'
CYAN='\033[0;36m'
RESET='\033[0m'

# Scores and Stats
player_score=0
computer_score=0
ties=0
streak=0
total_games=0

# Welcome message
clear
echo "================================"
echo "      BASH BATTLE!"
echo "================================"
echo "Welcome to RPS!"
echo

# Main game loop
while true
do
    echo "Choose your hand sign!"
    echo
    echo "1) Rock"
    echo "2) Paper"
    echo "3) Scissors"
    echo "Q) Quit"
    echo

    read -p "Your choice: " choice

    # Allow player to quit
    if [[ "$choice" == "q" || "$choice" == "Q" ]]; then
        break
    fi

    # Check for valid input
    case $choice in
        1) player="Rock" ;;
        2) player="Paper" ;;
        3) player="Scissors" ;;
        *)
            echo "Invalid choice! Please enter 1, 2, 3, or Q."
            echo
            continue
            ;;
    esac

    # Generate random computer choice
    computer_num=$((RANDOM % 3 + 1))

    case $computer_num in
        1) computer="Rock" ;;
        2) computer="Paper" ;;
        3) computer="Scissors" ;;
    esac

    # Display choices
    echo
    echo "You chose: $player"
    echo "Computer chose: $computer"
    echo

    # Update total games
    ((total_games++))

    # Determine winner
    if [[ "$player" == "$computer" ]]; then
        echo -e "${YELLOW}IT'S A TIE!${RESET}"
        ((ties++))
        streak=0

    elif [[ "$player" == "Rock" && "$computer" == "Scissors" ]] ||
         [[ "$player" == "Paper" && "$computer" == "Rock" ]] ||
         [[ "$player" == "Scissors" && "$computer" == "Paper" ]]; then

        echo -e "${GREEN}YOU WIN!${RESET}"
        ((player_score++))
        ((streak++))

        # Win streak bonus message
        if (( streak >= 3 )); then
            echo -e "${GREEN}THREE-WIN STREAK! YAY!${RESET}"
        fi

        echo "Computer: Cheater."

    else
        echo -e "${RED}YOU LOSE!${RESET}"
        ((computer_score++))
        streak=0
        echo "Computer: You suck haha"

    fi

    # Display current score
    echo
    echo "========== SCORE =========="
    echo "You: $player_score"
    echo "Computer: $computer_score"
    echo "Ties: $ties"
    echo "==========================="
    echo

done

# Final statistics
echo
echo "================================"
echo "         FINAL RESULTS"
echo "================================"

echo "Total Games: $total_games"
echo -e "${GREEN}Your Wins: $player_score${RESET}"
echo -e "${RED}Computer Wins: $computer_score${RESET}"
echo -e "${YELLOW}Ties: $ties${RESET}"

# Calculate win percentage
if (( total_games > 0 )); then
    win_percentage=$((player_score * 100 / total_games))
else
    win_percentage=0
fi

echo "Win Percentage: $win_percentage%"

echo
echo "Thanks for playing BASH BATTLE!"
echo "================================"

