;;; Scheme code for Twenty-One Simulator


(define (twenty-one player-strategy house-strategy)
  (let ((house-initial-hand (make-new-hand (deal))))
    (let ((player-hand
           (play-hand player-strategy
                      (make-new-hand (deal))
                      (hand-up-card house-initial-hand))))
      (if (> (hand-total player-hand) 21)
          0                                ; ``bust'': player loses
          (let ((house-hand
                 (play-hand house-strategy
                            house-initial-hand
                            (hand-up-card player-hand))))
            (cond ((> (hand-total house-hand) 21)
                   1)                      ; ``bust'': house loses
                  ((> (hand-total player-hand)
                      (hand-total house-hand))
                   1)                      ; house loses
                  (else 0)))))))           ; player loses


(define (play-hand strategy my-hand opponent-up-card)
  (cond ((> (hand-total my-hand) 21) my-hand) ; I lose... give up
        ((strategy my-hand opponent-up-card) ; hit?
         (play-hand strategy
                    (hand-add-card my-hand (deal))
                    opponent-up-card))
        (else my-hand)))                ; stay


(import (chicken random))
(define (deal) (+ 1 (pseudo-random-integer 10)))


(define (make-new-hand first-card)
  (make-hand first-card first-card))


(define (make-hand up-card total)
  (cons up-card total))


(define (hand-up-card hand)
  (car hand))


(define (hand-total hand)
  (cdr hand))


(define (hand-add-card hand new-card)
  (make-hand (hand-up-card hand)
             (+ new-card (hand-total hand))))


(define (hit? your-hand opponent-up-card)
  (newline)
  (print "Opponent up card ")
  (print opponent-up-card)
  (newline)
  (print "Your Total: ")
  (print (hand-total your-hand))
  (newline)
  (print "Hit? ")
  (user-says-y?))


(define (user-says-y?) (eq? (read) 'y))

; PROBLEM 2:
    (define (stop-at n)
        (lambda (hand opponent-up-card)
            (< (hand-total hand) n)
        )
    )
;(twenty-one hit? (stop-at 16))

; PROBLEM 3:
    (define (test-strategy player-strategy house-strategy n)

        (let loop ((i 0) (wins 0))

            (if (= i n)
                    (begin (display wins) (newline))

                (let ((result (twenty-one player-strategy house-strategy)))
                (loop (+ i 1)
                    (+ wins result))
                )
            )
        )
    )
;(test-strategy (stop-at 14) (stop-at 16) 1000)

; PROBLEM 4:
    (define (watch-player player-strategy)

        (lambda (your-hand opponent-up-card)
            (newline)
            (print "Opponent up card ")
            (print opponent-up-card)
            (newline)
            (print "Your Total: ")
            (print (hand-total your-hand))
            (newline)

            (let ((decision (player-strategy your-hand opponent-up-card)))
                (cond
                    ((eq? decision #f)
                        (print "stay")
                        (newline)
                    )
                    ((eq? decision #t)
                        (print "hit")
                        (newline))
                    )
                    decision
                )
        )
    )
;(test-strategy (watch-player (stop-at 16)) (watch-player (stop-at 15)) 1)

; PROBLEM 5:
;Ben has finally gotten Louis to describe his Twenty-One strategy. Here is how Louis was playing. 
;If his hand contained fewer than 12 points, he always asked for another card. If his hand had more than 16 points, he always stayed with what he had. 
;If his hand had exactly 12 points, he took another card if his opponent's up card was less than 4. If his hand had exactly 16 points, he would stay if his opponent was 
;showing 10. If none of the above conditions held (his hand had between 12 and 16 points, exclusive), Louis would take a card if his opponent's up card was greater than 6, otherwise, 
;he would stay with what he had.Define a procedure called louis that implements Louis's strategy. Try Louis's strategy against the strategies of 
;stopping at 15, 16, and 17 by evaluating

(define (louis)
    (lambda (hand opponent-up-card)
        (cond
            ( (< (hand-total hand) 12) #t)
            ( (> (hand-total hand) 16) #f)
            ( (and (= (hand-total hand) 12) (< opponent-up-card 4)) #t)
            ( (and (= (hand-total hand) 16) (= opponent-up-card 10)) #f)
            ((and (>= (hand-total hand) 12) (<= (hand-total hand) 16) (> opponent-up-card 6)) #t)
            (else #f)
        )
    )
)
;(test-strategy (louis) (stop-at 15) 100)
;(test-strategy (louis) (stop-at 16) 100)
;(test-strategy (louis) (stop-at 17) 100)

; PROBLEM 6:
    (define (both player-strategy-1 player-strategy-2)
        (lambda (hand opponent-up-card)
            (and (player-strategy-1 hand opponent-up-card) (player-strategy-2 hand opponent-up-card))
        )
    )
;(twenty-one (both (stop-at 15) hit?) (stop-at 16))


