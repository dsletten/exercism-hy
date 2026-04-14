#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    LISP has been jokingly described as "the most intelligent way to misuse a computer".
;;;;    -- Edsger W. Dijkstra
;;;;
;;;;    Name:               rna-transcription.hy
;;;;
;;;;    Started:            Sun Mar 29 14:06:34 2026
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

(defn translate [nucleotide]
  (match nucleotide
    "G" "C"
    "C" "G"
    "T" "A"
    "A" "U"))

(defn to-rna [strand]
  (.join "" (gfor nucleotide strand (translate nucleotide))))

(defn to-rna [strand]
  (.translate strand (str.maketrans "ACGT" "UGCA")))
