#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    Lisp...not just beautiful, but strangely beautiful.
;;;;    -- Paul Graham
;;;;
;;;;    Name:               atbash-cipher.hy
;;;;
;;;;    Started:            Thu Apr  2 12:50:34 2026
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

(require hyrule [loop])
(import hyrule [recur])
(import hyrule.misc [inc dec])

(defn take [n seq]
  (cut seq None n))

(defn drop [n seq]
  (cut seq n None))

(defn take-drop [n seq]
  #((take n seq) (drop n seq)))

(defn group [seq n]
  (loop [[result []]
         [s (take-drop n seq)]]
    (let [#(a b) s] ; Have to unpack here???
      (if a
          (recur (+ result [a]) (take-drop n b))
          result))))

;;;
;;;    Wikipedia: E(x) = -(x + 1) mod m
;;;    Python % _is_ MOD not REM!
;;;
(defn atbash [text]
  (defn char-index [ch] (- (ord ch) (ord "a")))
  (defn index-char [n] (chr (+ n (ord "a"))))
  (defn xlate [ch]
    (if (.isalpha ch)
        (index-char (% (- (inc (char-index ch))) 26))
        ch))
  (.join "" (gfor ch (.lower text) :if (.isalnum ch) (xlate ch))))

(defn encode [plaintext]
  (.join " " (group (atbash plaintext) 5)))

(defn decode [encoded]
  (atbash encoded))

(defn encode [plaintext]
  (let [encoded (atbash plaintext)]
    (.join " " (gfor i (range 0 (len encoded) 5) (cut encoded i (+ i 5)))) ))
