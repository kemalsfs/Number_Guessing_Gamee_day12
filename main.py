import random
the_number = random.randint(1, 100)
mode = (input("Do you want the 'hard' or the 'easy' mode: "))
if mode == "hard":
    lives = 5
elif mode == "easy":
    lives = 10
else:
    print("Invalid mode")
    exit()
while lives > 0:
    guess = int(input("Guess the number: "))
    if guess == the_number:
        print("You guessed the number!")
        break
    elif guess < the_number:
        print("Too low")
    else:
        print("Too high")
    lives -= 1 
    if lives == 0:
        print("You lost!")
        break
    print(f"You have {lives} lives left")
    