#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    LISP has been jokingly described as "the most intelligent way to misuse a computer".
;;;;    -- Edsger W. Dijkstra
;;;;
;;;;    Name:               allergies.hy
;;;;
;;;;    Started:            Tue Apr 21 22:11:24 2026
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

(defclass Allergies []
  (setv allergens (dfor #(i allergen) (enumerate ["eggs" "peanuts" "shellfish" "strawberries" "tomatoes" "chocolate" "pollen" "cats"]) allergen (** 2 i)))
  (meth __init__ [@score])
  (meth allergic-to? [item]
    (bool (& (get Allergies.allergens item) @score)))
  (meth lst []
    (lfor allergen Allergies.allergens :if (@allergic-to? allergen) allergen)))
