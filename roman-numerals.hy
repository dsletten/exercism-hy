#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    In Lisp there is always more than one way to solve a problem.
;;;;    -- David Touretzky
;;;;
;;;;    Name:               roman-numerals.hy
;;;;
;;;;    Started:            Tue Apr  7 17:46:51 2026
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

;;;
;;;    Inspired by:
;;;    https://exercism.org/tracks/python/exercises/roman-numerals/solutions/jeffdparker
;;;    
;; (defn roman [number]
;;   (let [result []]
;;     (for [#(symbol value) (zip ["M" "CM" "D" "CD" "C" "XC" "L" "XL" "X" "IX" "V" "IV" "I"]
;;                                [1000 900 500 400 100 90 50 40 10 9 5 4 1])]
;;       (let [#(count number) (divmod number value)] ; Can't shadow!
;;         (.append result (* symbol count))))
;;     (.join "" result)))

(defn roman [number]
  (let [result []
        count 0]
    (for [#(symbol value) (zip ["M" "CM" "D" "CD" "C" "XC" "L" "XL" "X" "IX" "V" "IV" "I"]
                               [1000 900 500 400 100 90 50 40 10 9 5 4 1])]
      (setv #(count number) (divmod number value))
      (.append result (* symbol count)))
    (.join "" result)))

(defn roman [number]
  (let [result []]
    (for [#(symbol value) (zip ["M" "CM" "D" "CD" "C" "XC" "L" "XL" "X" "IX" "V" "IV" "I"]
                               [1000 900 500 400 100 90 50 40 10 9 5 4 1])]
      (setv #(count number) (divmod number value))
      (.append result (* symbol count)))
    (.join "" result)))
