#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    What I like about Lisp is that you can feel the bits between your toes.
;;;;    -- Drew McDermott
;;;;
;;;;    Name:               card-games.hy
;;;;
;;;;    Started:            Wed Apr  1 18:53:15 2026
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

(import hyrule.misc [inc dec])

(defn get-rounds [number [size 3]]
  (list (range number (+ number size))))

(defn concatenate-rounds [rounds-1 rounds-2]
  (+ rounds-1 rounds-2))

(defn list-contains-rounds [rounds number]
  (in number rounds))

(defn card-average [hand]
  (/ (sum hand) (len hand)))

(defn approx-average-is-average [hand]
  (defn strategy1 [] (/ (+ (get hand 0) (get hand -1)) 2))
  (defn strategy2 [] (get hand (// (len hand) 2)))
  (let [average (card-average hand)]
    (or (= average (strategy1))
        (= average (strategy2)))) )

(defn average-even-is-average-odd [hand]
  (defn partition [xs ys i]
    (if (= i (len hand))
        #(xs ys)
        (partition ys (+ xs (get hand i)) (inc i))))
  (let [#(evens odds) (partition [] [] 0)]
    (= (card-averages evens) (card-averages odds))))

(defn maybe-double-last [hand]
  (defn jack? [card]
    (= card 11))
  (defn double [card]
    (if (jack? card) (* card 2) card))
  (+ (cut hand None -1) [(double (get hand -1))]))
