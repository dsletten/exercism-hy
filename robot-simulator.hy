#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    Lisp...not just beautiful, but strangely beautiful.
;;;;    -- Paul Graham
;;;;
;;;;    Name:               robot-simulator.hy
;;;;
;;;;    Started:            Mon Apr 20 23:09:05 2026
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

(import enum [Enum auto])
(import hyrule)
(require hyrule [meth])
(import hyrule.misc [inc dec])

(defclass Direction [Enum]
  (setv NORTH (auto)
        EAST (auto)
        SOUTH (auto)
        WEST (auto)))

;(NORTH, EAST, SOUTH, WEST) = list(Direction)

(defclass Robot []
  (meth __init__ [[direction Direction.NORTH] [x 0] [y 0]]
    (setv @direction direction
          @coordinates #(x y)))
  (meth turn-right []
    (setv @direction (match @direction
                       Direction.NORTH Direction.EAST
                       Direction.EAST Direction.SOUTH
                       Direction.SOUTH Direction.WEST
                       Direction.WEST Direction.NORTH)))
  (meth turn-left []
    (setv @direction (match @direction
                       Direction.NORTH Direction.WEST
                       Direction.EAST Direction.NORTH
                       Direction.SOUTH Direction.EAST
                       Direction.WEST Direction.SOUTH)))
  (meth advance []
    (let [#(x y) @coordinates]
      (setv @coordinates (match @direction
                           Direction.NORTH #(x (inc y))
                           Direction.EAST #((inc x) y)
                           Direction.SOUTH #(x (dec y))
                           Direction.WEST #((dec x) y)))) )
  (meth move [instructions]
    (for [instruction instructions]
      (match instruction
        "L" (@turn-left)
        "R" (@turn-right)
        "A" (@advance)))) )
