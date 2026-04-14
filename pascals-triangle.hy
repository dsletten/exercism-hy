#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    What I like about Lisp is that you can feel the bits between your toes.
;;;;    -- Drew McDermott
;;;;
;;;;    Name:               pascals-triangle.hy
;;;;
;;;;    Started:            Tue Mar 17 21:06:06 2026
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
(import hyrule.misc [inc dec])
(import hyrule.iterables [thru])
(require hyrule [loop])
(import hyrule.control [recur])

(defn rows [row-count]
  (defn row [i]
    (loop [[c 1]
           [v 1]
           [result []]]
      (if (> c i)
          result
          (recur (inc c) (// (* v (- i c)) c) (+ result [v])))) )
  (if (< row-count 0)
      (raise (ValueError "number of rows is negative"))
      (lfor i (thru 1 row-count) (row i))))
