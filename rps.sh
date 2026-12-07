#!/bin/bash
# Rock, Paper, Scissors Game - Desmond Williams
# Initialize scores and statistics.
player_score=0
computer_score=0
ties=0
total_games=0
streak=0
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
RESET='\033[0m'
echo '================================'
echo '     ROCK PAPER SCISSORS'
echo '          BASH BATTLE!'
echo '================================'
echo 'Welcome! Can you defeat the computer?'
# Main game loop and input validation.
while true; do
    echo ''
    echo 'Choose your weapon!'
    echo '1) Rock'
    echo '2) Paper'
    echo '3) Scissors'
    echo 'Q) Quit'
    read -r -p 'Your choice: ' choice || break
    case "$choice" in
        1) player='Rock' ;;
        2) player='Paper' ;;
        3) player='Scissors' ;;
        q|Q) echo 'Thanks for playing!'; break ;;
        *) echo 'Invalid choice. Please try again.'; continue ;;
    esac
    # Generate a random computer choice.
    random_number=$((RANDOM % 3 + 1))
    case "$random_number" in
        1) computer='Rock' ;;
        2) computer='Paper' ;;
        3) computer='Scissors' ;;
    esac
    echo ''
    echo "You chose: $player"
    echo "Computer chose: $computer"
    total_games=$((total_games + 1))
    # Determine the winner and update scores.
    if [[ "$player" == "$computer" ]]; then
        echo -e "${YELLOW}IT'S A TIE!${RESET}"
        echo 'Computer: Great minds think alike.'
        ties=$((ties + 1))
        streak=0
    elif [[ "$player" == 'Rock' && "$computer" == 'Scissors' ]] ||
         [[ "$player" == 'Paper' && "$computer" == 'Rock' ]] ||
         [[ "$player" == 'Scissors' && "$computer" == 'Paper' ]]; then
        echo -e "${GREEN}YOU WIN!${RESET}"
        echo 'Computer: You got lucky!'
        player_score=$((player_score + 1))
        streak=$((streak + 1))
        if [[ $streak -ge 3 ]]; then
            echo -e "${GREEN}$streak-WIN STREAK!${RESET}"
            echo 'The terminal fears you!'
        fi
    else
        echo -e "${RED}COMPUTER WINS!${RESET}"
        echo 'Computer: Better luck next time, human!'
        computer_score=$((computer_score + 1))
        streak=0
    fi
    echo ''
    echo '----------------------------'
    echo 'Current Score'
    echo "You: $player_score"
    echo "Computer: $computer_score"
    echo "Ties: $ties"
    echo '----------------------------'
done
# Calculate win percentage with command substitution.
if [[ $total_games -gt 0 ]]; then
    win_percentage=$(awk -v wins="$player_score" -v total="$total_games" 'BEGIN {printf "%.2f", (wins / total) * 100}')
else
    win_percentage='0.00'
fi
# Display final statistics and overall winner.
echo ''
echo -e "${BLUE}================================${RESET}"
echo '          FINAL SCORE'
echo '================================'
echo "Total rounds: $total_games"
echo "Your wins: $player_score"
echo "Computer wins: $computer_score"
echo "Ties: $ties"
echo "Win percentage: $win_percentage%"
if [[ $player_score -gt $computer_score ]]; then
    echo -e "${GREEN}YOU ARE THE CHAMPION!${RESET}"
elif [[ $computer_score -gt $player_score ]]; then
    echo -e "${RED}THE COMPUTER IS THE CHAMPION!${RESET}"
else
    echo -e "${YELLOW}THE GAME ENDED IN A TIE!${RESET}"
fi
echo '================================'
echo 'Thank you for playing Bash Battle!'
