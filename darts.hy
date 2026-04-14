#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    APL is like a perfect diamond: if you add anything to it, it becomes flawed. In contrast, Lisp is like a ball of mud--if you add more to it, you get a bigger ball of mud.
;;;;    -- Joel Moses (attributed)
;;;;
;;;;    Name:               darts.hy
;;;;
;;;;    Started:            Mon Mar 16 13:07:24 2026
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

(defn score [x y]
  (let [r (abs (complex x y))]
    (cond (<= r 1) 10
          (<= r 5) 5
          (<= r 10) 1
          True 0)))
