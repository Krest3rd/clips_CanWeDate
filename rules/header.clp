(deftemplate ui-question
  (slot id (type SYMBOL))
  (slot attribute (type SYMBOL))
)

(deftemplate verdict
  (slot code (type SYMBOL))
)

; --- Step 1: category ---
(defrule ask-category
  (not (category ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_category) (attribute category)))
)

; --- Step 2: specific relationship within 'other' ---
(defrule ask-specific-other
  (category other)
  (not (relationship ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_specific_other) (attribute relationship)))
)

(defrule ask-specific-professional
  (category professional)
  (not (relationship ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_specific_professional) (attribute relationship)))
)
