#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    APL is like a perfect diamond: if you add anything to it, it becomes flawed. In contrast, Lisp is like a ball of mud--if you add more to it, you get a bigger ball of mud.
;;;;    -- Joel Moses (attributed)
;;;;
;;;;    Name:               cater-waiter.hy
;;;;
;;;;    Started:            Mon Apr  6 18:36:58 2026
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

(import functools)
(import operator)

;; from sets_categories_data import (VEGAN,
;;                                   VEGETARIAN,
;;                                   KETO,
;;                                   PALEO,
;;                                   OMNIVORE,
;;                                   ALCOHOLS,
;;                                   SPECIAL_INGREDIENTS)

(defn clean-ingredients [dish-name dish-ingredients]
  #(dish-name (set dish-ingredients)))

(defn check-drinks [drink-name drink-ingredients]
  (if (& ALCOHOLS (set drink-ingredients))
      f"{drink-name} Cocktail"
      f"{drink-name} Mocktail"))

(defn categorize-dish [dish-name dish-ingredients]
  (cond (<= dish-ingredients VEGAN) f"{dish-name}: VEGAN"
        (<= dish-ingredients VEGETARIAN) f"{dish-name}: VEGETARIAN"
        (<= dish-ingredients PALEO) f"{dish-name}: PALEO"
        (<= dish-ingredients KETO) f"{dish-name}: KETO"
        (<= dish-ingredients OMNIVORE) f"{dish-name}: OMNIVORE"))

(defn tag-special-ingredients [dish]
  (let [#(name ingredients) dish]
    #(name (& (set ingredients) SPECIAL-INGREDIENTS))))

(defn compile-ingredients [dishes]
  (functools.reduce operator.or_ dishes))

(defn separate-appetizers [dishes appetizers]
  (list (- (set dishes) (set appetizers))))

(defn singleton-ingredients [dishes intersection]
  (compile-ingredients (lfor dish dishes (- dish intersection))))
