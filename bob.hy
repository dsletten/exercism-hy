#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    If you give someone Fortran, he has Fortran. If you give someone Lisp, he has any language he pleases.
;;;;    -- Guy Steele
;;;;
;;;;    Name:               bob.hy
;;;;
;;;;    Started:            Tue Mar 31 12:05:07 2026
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

(defclass Response []
  (meth respond [] "Whatever."))

(defclass QuestionResponse [Response]
  (meth respond [] "Sure."))

(defclass YelledResponse [Response]
  (meth respond [] "Whoa, chill out!"))

(defclass YelledQuestionResponse [YelledResponse QuestionResponse]
  (meth respond [] "Calm down, I know what I'm doing!"))

(defclass SilentTreatment [Response]
  (meth respond [] "Fine. Be that way!"))

(defn silent? [s]
  (not s))

(defn question? [s]
  (= "?" (get s -1)))

(defn yelled? [s]
  (and (any (gfor c s (.isalpha c)))
       (not (any (gfor c s (.islower c)))) ))

(defn choose-response [trimmed]
  (cond (silent? trimmed) (SilentTreatment)
        (and (question? trimmed) (yelled? trimmed)) (YelledQuestionResponse)
        (question? trimmed) (QuestionResponse)
        (yelled? trimmed) (YelledResponse)
        True (Response)))

(defn response [hey-bob]
  (.respond (choose-response (.strip hey-bob))))
    
