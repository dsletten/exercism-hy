#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    Lisp is a language for doing what you've been told is impossible.
;;;;    -- Kent Pitman
;;;;
;;;;    Name:               robot-name.hy
;;;;
;;;;    Started:            Fri Apr 24 22:13:12 2026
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

(import random)
(import string)

(import hyrule)
(require hyrule [meth])

(defclass Robot[]
  (setv name-cache (set))
  (meth __init__ []
    (setv @name (Robot.generate-name)))
  (meth reset []
    (setv @name (Robot.generate-name)))
  (defn [staticmethod] generate-name []
    (let [name (.join "" (+ (random.sample string.ascii_uppercase 2)
                            (random.sample string.digits 3)))]
      (if (in name Robot.name-cache)
          (Robot.generate-name)
          (do (.add Robot.name-cache name)
              name)))) )
