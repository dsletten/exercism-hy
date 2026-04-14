#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    Programming should be fun. Programs should be beautiful.
;;;;    -- Paul Graham
;;;;
;;;;    Name:               scrabble-score.hy
;;;;
;;;;    Started:            Sat Apr  4 21:10:14 2026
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

(defn score-tile [tile]
  (match (.lower tile)
    (| "a"  "e"  "i"  "o"  "u"  "l"  "n"  "r"  "s"  "t") 1
    (| "d" "g") 2
    (| "b"  "c"  "m"  "p") 3
    (| "f"  "h"  "v"  "w"  "y") 4
    "k" 5
    (| "j" "x") 8
    (| "q" "z") 10
    _ 0))
    
(defn score [word]
  (sum (gfor tile word (score-tile tile))))
