import random
attempts = 0
computer_number = 0

game_running = True
answer_guessed = False
is_game_over = False

def reset_game():
    global attempts
    global computer_number
    global answer_guessed
    global is_game_over
    attempts = 0
    computer_number = random.randint(1,100)
    answer_guessed = False
    is_game_over = False



reset_game()
print("Lets play guess the number")
while game_running:
    print(computer_number)
    if not is_game_over:
        player_string = input("Enter a number:\n")
        player_number = 0
        number_valid = False
        try:
            player_number = int(player_string)
            if player_number >= 1 and player_number <= 100:
                number_valid = True
        except ValueError:
            print("Invalid number")
        
        if number_valid:
            if player_number == computer_number:
                print("You got the number")
                if attempts > 1:
                    print("You did it in " + str(attempts + 1) + " attempt")
                else:
                                   answer_guessed = True
                is_game_over = True
            else:
                print("You didn't get the number")
                attempts += 1
        if attempts > 7 or answer_guessed:
            if attempts > 7:
                print("You ran out of attempts")
            is_game_over = True
    else:
        answer = input("Do you want to play again? (Yes) (No)")
        if answer == "Yes":
            reset_game()
        elif answer == "No":
            print("goodbye")
            game_running = False


    
