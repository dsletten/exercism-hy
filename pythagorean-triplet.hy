#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    A LISP programmer knows the value of everything, but the cost of nothing.
;;;;    -- Alan Perlis
;;;;
;;;;    Name:               pythagorean-triplet.hy
;;;;
;;;;    Started:            Mon Mar 16 18:38:49 2026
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

(import math)

(setv RIGHT-ISOCELES-PERIMETER-RATIO (+ 1 1 (math.sqrt 2)))

(defn triplets-with-sum [number]
  (let [result []]
    (for [a (range 1 (math.ceil (/ number RIGHT-ISOCELES-PERIMETER-RATIO)))]
      (let [b+c (- number a)
            [c modulo] (divmod (+ (** a 2) (** b+c 2)) (* 2 b+c))]
        (when (= modulo 0)
          (.append result [a (- b+c c) c]))))
    result))
