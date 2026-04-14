#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    Of all the languages I know, I like Lisp the best, simply because it's the most beautiful.
;;;;    -- Paul Graham
;;;;
;;;;    Name:               prime-factors.hy
;;;;
;;;;    Started:            Sat Apr  4 21:42:50 2026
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

(import hyrule)
(require hyrule [loop])
(import hyrule.control [recur])

(defn divides? [d n]
  (= 0 (% n d)))

(defn ld [n]
  (ldf 2 n 1))

(defn ld [n]
  (loop [[k 2] [step 1]]
    (cond (divides? k n) k
          (> (** k 2) n) n
          True (recur (+ k step) 2))))

(defn ldf [k n step]
  (cond (divides? k n) k
        (> (** k 2) n) n
        True (ldf (+ k step) n 2)))

(defn factors [n]
  (if (= n 1)
      []
      (let [p (ld n)]
        (+ [p] (factors (// n p)))) ))

;(factors 93819012551) => (11 9539 894119)
