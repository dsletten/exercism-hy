#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    Pascal is for building pyramids—imposing, breathtaking, static structures built by armies pushing heavy blocks into place. Lisp is for building organisms...
;;;;    -- Alan Perlis
;;;;
;;;;    Name:               sieve.hy
;;;;
;;;;    Started:            Mon Apr 20 23:07:24 2026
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
(require hyrule [meth unless])
(import hyrule.misc [inc dec])

(defclass Type [Enum]
  (setv PRIME (auto)
        COMPOSITE (auto)))

(defclass Sieve []
  (meth __init__ [size]
    (setv @container (* [None] (inc size)))
    (@sift))
  (meth sift []
    (defn mark-multiples [p]
      (for [i (range (* p p) (len @container) p)]
        (setv (get @container i) Type.COMPOSITE)))
    (for [i (range 2 (len @container))]
      (unless (= (get @container i) Type.COMPOSITE)
        (setv (get @container i) Type.PRIME)
        (mark-multiples i))))
  (meth primes []
    (lfor i (range 2 (len @container)) :if (= (get @container i) Type.PRIME) i)))
      
(defn primes [limit]
  (.primes (Sieve limit)))
