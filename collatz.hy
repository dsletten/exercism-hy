#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    What I like about Lisp is that you can feel the bits between your toes.
;;;;    -- Drew McDermott
;;;;
;;;;    Name:               collatz.hy
;;;;
;;;;    Started:            Tue Apr  7 17:56:45 2026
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

(require hyrule [loop])
(import hyrule [recur])
(import hyrule.misc [inc dec])

(defn steps [n]
  (defn collatz [n l]
    (cond (= n 1) l
          (= 0 (% n 2)) (collatz (// n 2) (inc l))
          True (collatz (inc (* 3 n)) (inc l))))
  (if (< n 1)
      (raise (ValueError "Only positive integers are allowed"))
      (collatz n 0)))

(defn steps [n]
  (if (< n 1)
      (raise (ValueError "Only positive integers are allowed"))
      (loop [[n n]
             [l 0]]
        (cond (= n 1) l
              (= 0 (% n 2)) (recur (// n 2) (inc l))
              True (recur (inc (* 3 n)) (inc l)))) ))

