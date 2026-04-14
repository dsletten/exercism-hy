#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    Lisp is a programmable programming language.
;;;;    -- John Foderaro
;;;;
;;;;    Name:               black-jack.hy
;;;;
;;;;    Started:            Mon Mar 30 16:10:38 2026
;;;;    Modifications:
;;;;
;;;;    Purpose:
;;;;
;;;;
;;;;
;;;;    Calling Sequence:
;;;;
;;;;
;;;;    Inputs:
;;;;
;;;;    Outputs:
;;;;
;;;;    Example:
;;;;
;;;;    Notes:
;;;;
;;;;

"""Functions to help play and score a game of blackjack.

How to play blackjack:    https://bicyclecards.com/how-to-play/blackjack/
"Standard" playing cards: https://en.wikipedia.org/wiki/Standard_52-card_deck
"""

(defn value-of-card [card]
    """Determine the scoring value of a card.

    :param card: str - given card.
    :return: int - value of a given card.  See below for values.

    1.  'J', 'Q', or 'K' (otherwise known as "face cards") = 10
    2.  'A' (ace card) = 1
    3.  '2' - '10' = numerical value.
    """
  (cond (in card ["J" "Q" "K"]) 10
        (= card "A") 1
        True (int card)))

"""Determine which card has a higher value in the hand.

    :param card_one, card_two: str - cards dealt in hand.  See below for values.
    :return: str or tuple - resulting Tuple contains both cards if they are of equal value.

    1.  'J', 'Q', or 'K' (otherwise known as "face cards") = 10
    2.  'A' (ace card) = 1
    3.  '2' - '10' = numerical value.
"""
(defn higher-card [card-one card-two]
  (defn compare-cards [value-one value-two]
    (cond (> value-one value-two) card-one
          (> value-two value-one) card-two
          True #(card-one card-two)))

  (compare-cards (value-of-card card-one) (value-of-card card-two)))

    """Calculate the most advantageous value for the ace card.

    :param card_one, card_two: str - card dealt. See below for values.
    :return: int - either 1 or 11 value of the upcoming ace card.

    1.  'J', 'Q', or 'K' (otherwise known as "face cards") = 10
    2.  'A' (ace card) = 11 (if already in hand)
    3.  '2' - '10' = numerical value.
    """
(defn value-of-ace [card-one card-two]
  (let [value-of-hand (+ (value-of-card card-one)
                         (value-of-card card-two))]
    (if (and (<= value-of-hand 10) (not (in "A" #(card-one card-two))))
        11
        1)))

    """Determine if the hand is a 'natural' or 'blackjack'.

    :param card_one, card_two: str - card dealt. See below for values.
    :return: bool - is the hand is a blackjack (two cards worth 21).

    1.  'J', 'Q', or 'K' (otherwise known as "face cards") = 10
    2.  'A' (ace card) = 11 (if already in hand)
    3.  '2' - '10' = numerical value.
    """

(defn blackjack? [card-one card-two]
  (and (in "A" [card-one card-two])
       (or (in card-one ["10" "J" "Q" "K"])
           (in card-two ["10" "J" "Q" "K"]))))

(defn blackjack? [card-one card-two]
  (and (in "A" [card-one card-two])
       (or (= 10 (value-of-card card-one))
           (= 10 (value-of-card card-two)))) )

    """Determine if a player can split their hand into two hands.

    :param card_one, card_two: str - cards dealt.
    :return: bool - can the hand be split into two pairs? (i.e. cards are of the same value).
    """
(defn split-pairs? [card-one card-two]
  (= (value-of-card card-one) (value-of-card card-two)))

    """Determine if a blackjack player can place a double down bet.

    :param card_one, card_two: str - first and second cards in hand.
    :return: bool - can the hand can be doubled down? (i.e. totals 9, 10 or 11 points).
    """
(defn double-down? [card-one card-two]
  (<= 9 (+ (value-of-card card-one) (value-of-card card-two)) 11))

