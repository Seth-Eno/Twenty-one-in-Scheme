This is an implementation of the game 21 (blackjack) in Scheme

To play run the twenty-one funciton:
(twenty-one (player 1's strategy) (computer strategy))
For example: (twenty-one hit? (stop-at 16))

strategies are:
hit? - decide each time whether to hit or stop
stop-at(number) - stop once you have at least (number) in your hand
lous - a complex strategy detailed below:
If the hand contains fewer than 12 points, always hit. If the hand has more than 16 points, always stay. If the hand has exactly 12 points, hit if opponent's up card is less than 4. If the hand has exactly 16 points, stay if opponent is showing 10. If none of the above conditions are true (the hand has between 12 and 16 points, exclusive), take a card if the opponent's up card is greater than 6, otherwise, stay.
both(strategy_1 strategy_2) will hit if the conitions of both strategies are true

To test strategies against each other run the test-startegy function:
(test-stategy (first startegy) (second strategy) (number of trials))
for example: (test-strategy (stop-at 16) (stop-at 15) 10)
this will return the number of times the first strategy won

To see what is happeneing in simulated games use the watch-player function:
(test-strategy (watch-player (stop-at 16)) (watch-player (stop-at 15)) 10)