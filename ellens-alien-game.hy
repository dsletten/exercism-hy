#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    Lisp...not just beautiful, but strangely beautiful.
;;;;    -- Paul Graham
;;;;
;;;;    Name:               ellens-alien-game.hy
;;;;
;;;;    Started:            Tue Mar 17 22:42:05 2026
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
(require hyrule [meth])
(import hyrule.misc [inc dec])

(defclass Alien []
  (setv total-aliens-created 0)
  (meth __init__ [@x-coordinate @y-coordinate]
    (setv @health 3)
    (setv Alien.total-aliens-created (inc Alien.total-aliens-created)))
  (meth hit []
    (when (@alive?)
      (setv @health (dec @health))))
  (meth alive? []
    (> @health 0))
  (meth teleport [x y]
    (setv @x-coordinate x
          @y-coordinate y)))

(defn new-aliens-collection [coords]
  (lfor [x y] coords (Alien x y)))
