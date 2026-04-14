#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    A LISP programmer knows the value of everything, but the cost of nothing.
;;;;    -- Alan Perlis
;;;;
;;;;    Name:               yacht.hy
;;;;
;;;;    Started:            Wed Apr  8 19:16:46 2026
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

(import enum [Enum auto])

(defclass Category [Enum]
  (setv YACHT (auto)
        ONES (auto)
        TWOS (auto)
        THREES (auto)
        FOURS (auto)
        FIVES (auto)
        SIXES (auto)
        FULL_HOUSE (auto)
        FOUR_OF_A_KIND (auto)
        LITTLE_STRAIGHT (auto)
        BIG_STRAIGHT (auto)
        CHOICE (auto)))

;; #
;; #    https://exercism.org/tracks/python/exercises/yacht/solutions/yawpitch
;; #    globals().update({c.name: c for c in Category})
;; #    
;; (YACHT, ONES, TWOS, THREES, FOURS, FIVES, SIXES, FULL_HOUSE, FOUR_OF_A_KIND, LITTLE_STRAIGHT, BIG_STRAIGHT, CHOICE) = list(Category)

(defn count-dice [n scores]
  (* n (.count scores n)))

(defn yacht [scores]
  (if (= 1 (len (set scores)))
      50
      0))

(defn straight? [scores]
  (all (gfor #(a b) (zip scores (cut scores 1 None)) (= 1 (- b a)))) )

(defn straight [kind scores]
  (let [sorted-scores (sorted scores)]
    (if (straight? sorted-scores)
        (match kind
          Category.LITTLE_STRAIGHT (if (= 1 (get sorted-scores 0)) 30 0)
          Category.BIG_STRAIGHT (if (= 2 (get sorted-scores 0)) 30 0))
        0)))

(defn four-of-a-kind [dice]
  (let [fours (list (filter (fn [die] (>= (.count dice die) 4)) dice))]
    (if fours
        (* 4 (get fours 0))
        0)))

(defn full-house [dice]
  (let [bag (set dice)]
    (if (= 2 (len bag))
        (match (lfor d (sorted bag) (.count dice d))
          (| #(2 3) #(3 2)) (sum dice)
          _ 0)
        0)))

(defn score [dice category]
  (match category
    Category.ONES (count-dice 1 dice)
    Category.TWOS (count-dice 2 dice)
    Category.THREES (count-dice 3 dice)
    Category.FOURS (count-dice 4 dice)
    Category.FIVES (count-dice 5 dice)
    Category.SIXES (count-dice 6 dice)
    Category.YACHT (yacht dice)
    Category.CHOICE (sum dice)
    Category.LITTLE-STRAIGHT (straight Category.LITTLE-STRAIGHT dice)
    Category.BIG-STRAIGHT (straight Category.BIG-STRAIGHT dice)
    Category.FOUR-OF-A-KIND (four-of-a-kind dice)
    Category.FULL-HOUSE (full-house dice)))
