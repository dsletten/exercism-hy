#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    Of all the languages I know, I like Lisp the best, simply because it's the most beautiful.
;;;;    -- Paul Graham
;;;;
;;;;    Name:               binary-search.hy
;;;;
;;;;    Started:            Fri Mar 27 14:28:37 2026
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

(defn find [search-list value]
  (defn search [low high]
    (if (< high low)
        (raise (ValueError "value not in array"))
        (let [mid (// (+ low high) 2)
              current (get search-list mid)]
          (cond (< current value) (search (+ mid 1) high)
                (< value current) (search low (- mid 1))
                True mid))))
