attempts = 0
computer_number = 0

game_running = true
answer_guessed = false
is_game_over = false

function reset_game()
    attempts = 0
    computer_number = math.random(1,100)
    answer_guessed = false
    is_game_over = false
    
end 



reset_game()
print(computer_number)
print("Lets play guess the number")
while game_running do
    if not is_game_over then
        io.write("Attempt:".. tostring(attempts + 1).. "Enter a number:\n")
        
        
        player_string = io.read()
        
        player_number = tonumber(player_string)
        number_valid = False
        
        if player_number then
            if player_number >= 1 and player_number <= 100 then
                number_valid = true
                
            end
        else
            print("Invalid number")
        end
        print(player_number == computer_number)
        if number_valid then
            if player_number == computer_number then
                print("You got the number")
                if attempts > 1 then
                    print("You did it in " + tostring(attempts + 1) + " attempt")
                else
                    answer_guessed = true
                    is_game_over = true
                end
            else
                print("You didn't get the number")
                attempts = attempts + 1
            end
        end
        if attempts > 7 or answer_guessed then
            if attempts > 7 then
                print("You ran out of attempts")
            is_game_over = true
            end
        end
    else
        io.write("Do you want to play again? (Yes) (No)")
        answer = io.read()
        if answer == "Yes" then
            reset_game()
        elseif answer == "No" then
            print("goodbye")
            game_running = false
        end
    end
end

    