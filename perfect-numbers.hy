#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    In Lisp there is always more than one way to solve a problem.
;;;;    -- David Touretzky
;;;;
;;;;    Name:               perfect-numbers.hy
;;;;
;;;;    Started:            Mon Apr  6 18:21:38 2026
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
(import hyrule)
(require hyrule [unless])
(import hyrule.iterables [thru])

(defn classify [n]
  (defn aliquot-factors [n]
    (let [result []]
      (for [i (thru 1 (math.isqrt n))]
        (let [#(q r) (divmod n i)]
          (when (= r 0)
            (.append result i)
            (unless (= i q)
              (.append result q)))) )
      (.remove result n)
      result))
  (defn examine [n sum]
    (cond (< sum n) "deficient"
          (= sum n) "perfect"
          True "abundant"))
  (if (> n 0)
      (examine n (sum (aliquot-factors n)))
      (raise (ValueError "Classification is only possible for positive integers."))))
