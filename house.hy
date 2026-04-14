#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    A LISP programmer knows the value of everything, but the cost of nothing.
;;;;    -- Alan Perlis
;;;;
;;;;    Name:               house.hy
;;;;
;;;;    Started:            Wed Mar 18 22:02:21 2026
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
(import hyrule.iterables [thru])
(import hyrule.misc [inc dec])

(defclass Verse []
  (meth __init__ [@subject [@action None] [@successor None]])
  (meth state []
    (if @successor
        f"the {@subject} that {@action} {(.state @successor)}"
        f"the {@subject}")))

(setv house (Verse "house that Jack built"))
(setv malt (Verse "malt" "lay in" house))
(setv rat (Verse "rat" "ate" malt))
(setv cat (Verse "cat" "killed" rat))
(setv dog (Verse "dog" "worried" cat))
(setv cow (Verse "cow with the crumpled horn" "tossed" dog))
(setv maiden (Verse "maiden all forlorn" "milked" cow))
(setv man (Verse "man all tattered and torn" "kissed" maiden))
(setv priest (Verse "priest all shaven and shorn" "married" man))
(setv rooster (Verse "rooster that crowed in the morn" "woke" priest))
(setv farmer (Verse "farmer sowing his corn" "kept" rooster))
(setv horse-hound-horn (Verse "horse and the hound and the horn" "belonged to" farmer))

(defn recite [start end]
  (let [verses [house malt rat cat dog cow maiden man priest rooster farmer horse-hound-horn]]
    (lfor i (thru start end) f"This is {(.state (get verses (dec i)))}.")))

    
