#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    APL is like a perfect diamond: if you add anything to it, it becomes flawed. In contrast, Lisp is like a bean bag--you can sit on a bean bag and squash it, but it will always rise again.
;;;;    -- Joel Moses (attributed)
;;;;
;;;;    Name:               matching-brackets.hy
;;;;
;;;;    Started:            Tue Mar 17 23:12:44 2026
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

(defn matching-delimiter [ch]
  (match ch
    ")" "("
    "]" "["
    "}" "{"))

(defn paired? [input-string]
  (let [stack []]
    (for [ch input-string]
      (match ch
        (| "(" "[" "{") (.append stack ch)
        (| ")" "]" "}") (when (or (not stack) (!= (.pop stack) (matching-delimiter ch)))
                          (return False))))
    (not stack)))
