#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    Lisp...not just beautiful, but strangely beautiful.
;;;;    -- Paul Graham
;;;;
;;;;    Name:               all-your-base.hy
;;;;
;;;;    Started:            Wed Mar 25 23:04:16 2026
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

(import functools)

(defn all-valid-digits? [digits base]
  (all (gfor digit digits (<= 0 digit base))))

(defn horners [digits base]
  (functools.reduce (fn [sum d] (+ (* sum base) d)) digits 0))

(defn convert [n base]
  (defn convert-base [n result]
    (if (< n base)
        (+ [n] result)
        (let [#(f r) (divmod n base)]
          (convert-base f (+ [r] result)))) )
  (convert-base n []))

(defn rebase [input-base digits output-base]
  (cond (< input-base 2) (raise (ValueError "input base must be >= 2"))
        (< output-base 2) (raise (ValueError "output base must be >= 2"))
        (all-valid-digits? digits input-base) (convert (horners digits input-base) output-base)
        True (raise (ValueError "all digits must satisfy 0 <= d < input base"))))
