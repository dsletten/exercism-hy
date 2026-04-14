#!/usr/bin/env hy
;;;;    Hey, Emacs, this is a -*- Mode: Hy -*- file!
;;;;
;;;;    Lisp is the medium of choice for people who enjoy free style and flexibility.
;;;;    -- Gerald Jay Sussman
;;;;
;;;;    Name:               dict-methods.hy
;;;;
;;;;    Started:            Wed Mar 25 20:28:50 2026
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
(import hyrule.misc [inc dec])

(defn add-item [current-cart items-to-add]
  (for [item items-to-add]
    (setv (get current-cart item) (inc (.get current-cart item 0))))
  current-cart)

;; => (add-item {"Apple" 1 "Banana" 4} #("Apple" "Banana" "Orange"))
;; add_item({'Apple': 1, 'Banana': 4}, ('Apple', 'Banana', 'Orange'))
;; ------------------------------
;; {"Apple" 2  "Banana" 5  "Orange" 1}
;; => (add-item {"Orange" 1 "Raspberry" 1 "Blueberries" 10} ["Raspberry" "Blueberries" "Raspberry"])
;; add_item({'Orange': 1, 'Raspberry': 1, 'Blueberries': 10}, ['Raspberry', 'Blueberries', 'Raspberry'])
;; ------------------------------
;; {"Orange" 1  "Raspberry" 3  "Blueberries" 11}
;; => (add-item {"Broccoli" 1 "Banana" 1} #("Broccoli" "Kiwi" "Kiwi" "Kiwi" "Melon" "Apple" "Banana" "Banana"))
;; add_item({'Broccoli': 1, 'Banana': 1}, ('Broccoli', 'Kiwi', 'Kiwi', 'Kiwi', 'Melon', 'Apple', 'Banana', 'Banana'))
;; ------------------------------
;; {"Broccoli" 2  "Banana" 3  "Kiwi" 3  "Melon" 1  "Apple" 1}

(defn read-notes [notes]
  (add-item {} notes))

;; => (read-notes #("Apple" "Banana"))
;; read_notes(('Apple', 'Banana'))
;; ------------------------------
;; {"Apple" 1  "Banana" 1}
;; => (read-notes #("Orange" "Raspberry" "Blueberries"))
;; read_notes(('Orange', 'Raspberry', 'Blueberries'))
;; ------------------------------
;; {"Orange" 1  "Raspberry" 1  "Blueberries" 1}
;; => (read-notes ["Broccoli" "Kiwi" "Melon" "Apple" "Banana"])
;; read_notes(['Broccoli', 'Kiwi', 'Melon', 'Apple', 'Banana'])
;; ------------------------------
;; {"Broccoli" 1  "Kiwi" 1  "Melon" 1  "Apple" 1  "Banana" 1}

(defn update-recipes [ideas recipe-updates]
  (.update ideas recipe-updates)
  ideas)

;; => (update-recipes {"Banana Bread" {"Banana" 1  "Apple" 1  "Walnuts" 1  "Flour" 1  "Eggs" 2  "Butter" 1}  "Raspberry Pie" {"Raspberry" 1  "Orange" 1  "Pie Crust" 1  "Cream Custard" 1}} #(#("Banana Bread" {"Banana" 4  "Walnuts" 2  "Flour" 1  "Butter" 1  "Milk" 2  "Eggs" 3})))
;; update_recipes({'Banana Bread': {'Banana': 1, 'Apple': 1, 'Walnuts': 1, 'Flour': 1, 'Eggs': 2, 'Butter': 1}, 'Raspberry Pie': {'Raspberry': 1, 'Orange': 1, 'Pie Crust': 1, 'Cream Custard': 1}}, (('Banana Bread', {'Banana': 4, 'Walnuts': 2, 'Flour': 1, 'Butter': 1, 'Milk': 2, 'Eggs': 3}),))
;; ------------------------------
;; {"Banana Bread" {"Banana" 4  "Walnuts" 2  "Flour" 1  "Butter" 1  "Milk" 2  "Eggs" 3}  "Raspberry Pie" {"Raspberry" 1  "Orange" 1  "Pie Crust" 1  "Cream Custard" 1}}

(defn sort-entries [cart [reverse False]]
  (dict (sorted (.items cart) :reverse reverse)))

;; => (sort-entries  {"Banana" 4 "Apple" 2 "Orange" 1 "Pear" 12})
;; sort_entries({'Banana': 4, 'Apple': 2, 'Orange': 1, 'Pear': 12})
;; ------------------------------
;; {"Apple" 2  "Banana" 4  "Orange" 1  "Pear" 12}
;; => (sort-entries     {"Orange" 3 "Banana" 2 "Apple" 1})
;; sort_entries({'Orange': 3, 'Banana': 2, 'Apple': 1})
;; ------------------------------
;; {"Apple" 1  "Banana" 2  "Orange" 3}
;; => (sort-entries {"Apple" 2  "Raspberry" 2  "Blueberries" 5  "Broccoli" 2  "Kiwi" 1  "Melon" 4})
;; sort_entries({'Apple': 2, 'Raspberry': 2, 'Blueberries': 5, 'Broccoli': 2, 'Kiwi': 1, 'Melon': 4})
;; ------------------------------
;; {"Apple" 2  "Blueberries" 5  "Broccoli" 2  "Kiwi" 1  "Melon" 4  "Raspberry" 2}

(defn send-to-store [cart aisle-mapping]
  (sort-entries (dfor #(k v) (cart.items) k (+ [v] (get aisle-mapping k))) True))

;; => (send-to-store {"Banana" 3 "Apple" 2 "Orange" 1 "Milk" 2} {"Banana" ["Aisle 5" False]  "Apple" ["Aisle 4" False]  "Orange" ["Aisle 4" False]  "Milk" ["Aisle 2" True]})
;; send_to_store({'Banana': 3, 'Apple': 2, 'Orange': 1, 'Milk': 2}, {'Banana': ['Aisle 5', False], 'Apple': ['Aisle 4', False], 'Orange': ['Aisle 4', False], 'Milk': ['Aisle 2', True]})
;; ------------------------------
;; {"Orange" [1 "Aisle 4" False]  "Milk" [2 "Aisle 2" True]  "Banana" [3 "Aisle 5" False]  "Apple" [2 "Aisle 4" False]}

(defn update-store-inventory [fulfillment-cart store-inventory]
  (for [#(item #(count #* _)) (fulfillment-cart.items)]
    (setv #(inventory aisle refrigerated) (get store-inventory item)
          new-inventory (- inventory count)
          (get store-inventory item) [(if (= new-inventory 0) "Out of Stock" new-inventory)
                                      aisle
                                      refrigerated]))
  store-inventory)

;; => (update-store-inventory {"Orange" [1 "Aisle 4" False]  "Milk" [2 "Aisle 2" True]  "Banana" [3 "Aisle 5" False]  "Apple" [2 "Aisle 4" False]} {"Banana" [15 "Aisle 5" False]  "Apple" [12 "Aisle 4" False]  "Orange" [1 "Aisle 4" False]  "Milk" [4 "Aisle 2" True]})
;; update_store_inventory({'Orange': [1, 'Aisle 4', False], 'Milk': [2, 'Aisle 2', True], 'Banana': [3, 'Aisle 5', False], 'Apple': [2, 'Aisle 4', False]}, {'Banana': [15, 'Aisle 5', False], 'Apple': [12, 'Aisle 4', False], 'Orange': [1, 'Aisle 4', False], 'Milk': [4, 'Aisle 2', True]})
;; ------------------------------
;; {"Banana" [12 "Aisle 5" False]  "Apple" [10 "Aisle 4" False]  "Orange" ["Out of Stock" "Aisle 4" False]  "Milk" [2 "Aisle 2" True]}


