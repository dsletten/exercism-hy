#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    Pascal is for building pyramids—imposing, breathtaking, static structures built by armies pushing heavy blocks into place. Lisp is for building organisms...
;;;;    -- Alan Perlis
;;;;
;;;;    Name:               hamming.hy
;;;;
;;;;    Started:            Tue Mar 24 23:08:19 2026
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

(defn distance [strand-a strand-b]
  (if (= (len strand-a) (len strand-b))
      (sum (gfor [ch1 ch2] (zip strand-a strand-b) (!= ch1 ch2)))
      (raise (ValueError "Strands must be of equal length."))))
