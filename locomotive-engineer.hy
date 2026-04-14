#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    APL is like a perfect diamond: if you add anything to it, it becomes flawed. In contrast, Lisp is like a ball of mud--if you add more to it, you get a bigger ball of mud.
;;;;    -- Joel Moses (attributed)
;;;;
;;;;    Name:               locomotive-engineer.hy
;;;;
;;;;    Started:            Thu Mar 26 15:12:51 2026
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

(defn get-list-of-wagons [#* wagons]
  (list wagons))

(defn fix-list-of-wagons [each-wagons-id missing-wagons]
  (let [#(car1 car2 locomotive #* rest) each-wagons-id]
    [locomotive #* missing-wagons #* rest car1 car2]))

(defn add-missing-stops [route #** stops]
  {#** route #** {"stops" (list (stops.values))}})

(defn extend-route-information [route more-route-information]
  (| route more-route-information))

(defn fix-wagon-depot [wagons-rows]
  (lfor col (zip #* wagons-rows) (list col)))
