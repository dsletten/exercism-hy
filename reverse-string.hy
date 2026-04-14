#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    What I like about Lisp is that you can feel the bits between your toes.
;;;;    -- Drew McDermott
;;;;
;;;;    Name:               reverse-string.hy
;;;;
;;;;    Started:            Fri Mar 27 14:09:59 2026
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

(defn reverse [text]
  (cut text None None -1))

(defn reverse [text]
  (.join "" (reversed text)))

(defn reverse [text]
  (defn flip [s result]
    (if s
        (flip (cut s 1 None) (+ (get s 0) result))
        result))
  (flip text  ""))
