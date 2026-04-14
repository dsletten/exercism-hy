#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    What I like about Lisp is that you can feel the bits between your toes.
;;;;    -- Drew McDermott
;;;;
;;;;    Name:               nth-prime.hy
;;;;
;;;;    Started:            Mon Mar 16 19:55:00 2026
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

(import math)
(import hyrule)
(import hyrule.misc [inc dec])
(import hyrule.iterables [thru])
(require hyrule [loop])
(import hyrule.control [recur])

;; (defn prime? [n]
;;   (cond (< n 2) False
;;         (= n 2) True
;;         (= (% n 2) 0) False
;;         True (not (any (gfor factor (range 3 (+ (math.isqrt n) 1) 2)
;;                              (= (% n factor) 0)))) ))

(defn prime? [n]
  (cond (< n 2) False
        (= n 2) True
        (= (% n 2) 0) False
        True (not (any (gfor factor (thru 3 (math.isqrt n) 2)
                             (= (% n factor) 0)))) ))

;; (defn next-prime [n]
;;   (let [m n]
;;     (while True
;;       (when (prime? m)
;;         (return m))
;;       (setv m (+ m 1)))) )

(defn next-prime [n]
  (loop [[m n]]
    (if (prime? m)
        m
        (recur (inc m)))) )

;; (defn prime [number]
;;   (defn get-prime []
;;     (let [i 1
;;           p (next-prime 1)]
;;       (while (< i number)
;;         (setv i (+ i 1))
;;         (setv p (next-prime (+ p 1))))
;;       p))
;;   (if (> number 0)
;;       (get-prime)
;;       (raise (ValueError "there is no zeroth prime"))))

(defn prime [number]
  (defn get-prime []
    (loop [[i 1]
           [p (next-prime 1)]]
      (if (< i number)
          (recur (inc i) (next-prime (inc p)))
          p)))
  (if (> number 0)
      (get-prime)
      (raise (ValueError "there is no zeroth prime"))))
