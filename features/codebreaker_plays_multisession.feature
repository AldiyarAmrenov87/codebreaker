Feature: Codebreaker plays multisession
	
	As a Codebreaker
	I want to play several games in a row at my own discretion
	So that i can to try to improve my progress

		Scenario: multisession

			Given The secret codes are: "1234, 4321"
			And The match with "2" attempts left
			And The guesses are: "1235, 1234"
			And The answer to continue is "y"
			And The guesses are: "1324, 4312"
			And The answer to continue is "n"
			
			When I act out the scenario
			
			Then I should see "Welcome to Codebreaker"
			And I should see "Round #1."
			And I should see "Enter guess (2 attempts left):"

			Then I should see "+++"
			And I should see "Enter guess (1 attempts left):"

			Then I should see "++++"
			And I should see "Congratulations! You won!"
			And I should see "Play again? (y/n):"

			Then I should not see "Welcome to Codebreaker"
			And I should see "Round #2"
			And I should see "Enter guess (2 attempts left):"
      Then I should see "++--"
      And I should see "Enter guess (1 attempts left):"
			Then I should see "You lose! The secret code is 4321"
			And I should see "Play again? (y/n):"

			Then I should see "Game over"

    Scenario: invalid secret code

      Given The secret codes are: "123f"
      When I act out the scenario
      Then I should see 'The secret code format is invalid. Sorry, we will fix it as soon as possible.'
      And I should see 'Game over!'