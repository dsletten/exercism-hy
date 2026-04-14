#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    Lisp isn't a language, it's a building material.
;;;;    -- Alan Kay
;;;;
;;;;    Name:               sum-of-multiples.hy
;;;;
;;;;    Started:            Thu Apr  9 20:01:35 2026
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

(defn sum-of-multiples [limit factors]
  (sum (gfor m (range 1 limit) :if (any (gfor f factors (and f (= 0 (% m f)))) ) m)))

(defn sum-of-multiples [limit factors]
  (sum (set.union #* (lfor val factors (set (range val limit val)))) ))

