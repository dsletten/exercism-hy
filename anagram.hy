#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    If you give someone Fortran, he has Fortran. If you give someone Lisp, he has any language he pleases.
;;;;    -- Guy Steele
;;;;
;;;;    Name:               anagram.hy
;;;;
;;;;    Started:            Thu Mar 26 15:37:01 2026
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

(defn anagram? [word candidate]
  (and (!= word candidate)
       (= (sorted word) (sorted candidate))))

(defn find-anagrams [word candidates]
  (let [lower-word (word.lower)]
    (lfor candidate candidates
          :if (anagram? lower-word (candidate.lower))
          candidate)))

; (find-anagrams "allergy" ["gallery" "ballerina" "regally" "clergy" "largely" "leading"]) => ["gallery" "regally" "largely"]
