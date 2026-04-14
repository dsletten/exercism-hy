#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    Lisp is a programmable programming language.
;;;;    -- John Foderaro
;;;;
;;;;    Name:               armstrong.hy
;;;;
;;;;    Started:            Mon Mar 16 21:34:02 2026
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

(defn armstrong-number? [number]
  (let [k (if (= number 0) 0 (+ (int (math.log number 10)) 1))
        total 0]
    (for [i (range k)]
      (let [power (** 10 i)
            digit (// (- (% number (* 10 power)) (% number power)) power)]
        (setv total (+ total (** digit k)))) )
    (= total number)))
