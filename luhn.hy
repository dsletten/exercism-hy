#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    APL is like a perfect diamond: if you add anything to it, it becomes flawed. In contrast, Lisp is like a bean bag--you can sit on a bean bag and squash it, but it will always rise again.
;;;;    -- Joel Moses (attributed)
;;;;
;;;;    Name:               luhn.hy
;;;;
;;;;    Started:            Thu Apr  2 11:35:35 2026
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

(require hyrule [meth])
(import hyrule.misc [inc dec])

(defclass Luhn []
  (meth __init__ [@card-num])
  (meth valid []
    (defn sum-digits [digits sum count even?]
      (if (not digits)
          #(sum count)
          (let [#(first #* rest) digits]
            (match first
              " " (sum-digits rest sum count even?)
              _ :if (not (.isdigit first)) #(None None)
              _ (let [digit (int first)]
                  (if even?
                      (sum-digits rest (+ digit sum) (inc count) (not even?))
                      (let [#(q r) (divmod digit 5)]
                        (sum-digits rest (+ (* 2 r) q sum) (inc count) (not even?)))) )))) )
    (match (sum-digits (list (reversed @card-num)) 0 0 True)
      (| #(None None) #(_ (int (| 0 1)))) False
      #(sum _) (= 0 (% sum 10)))) )
