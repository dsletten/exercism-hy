#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    Pascal is for building pyramids—imposing, breathtaking, static structures built by armies pushing heavy blocks into place. Lisp is for building organisms...
;;;;    -- Alan Perlis
;;;;
;;;;    Name:               difference-of-squares.hy
;;;;
;;;;    Started:            Wed Mar 18 10:55:09 2026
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

(import functools [reduce])
(import operator [add])
(import hyrule)
(import hyrule.iterables [thru])

(defn square-of-sum [n]
  (** (reduce add (thru 1 n)) 2))

(defn sum-of-squares [n]
  (reduce add (gfor i (thru 1 n) (* i i))))

(defn difference-of-squares [number]
  (- (square-of-sum number)
     (sum-of-squares number)))

(defn square-of-sum [n]
  (** (sum (thru 1 n)) 2))

(defn sum-of-squares [n]
  (sum (gfor i (thru 1 n) (* i i))))

(defn square-of-sum [n]
  (// (* (** n 2) (** (+ n 1) 2)) 4))

(defn sum-of-squares [n]
  (// (* n (+ n 1) (+ (* 2 n) 1)) 6))

