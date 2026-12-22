(defrule ask-pet-really
  (relationship pet)
  (not (pet_really ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_pet_really) (attribute pet_really) (options yes not_exactly)))
)

(defrule ask-pet-farmer
  (relationship pet)
  (pet_really yes)
  (not (pet_farmer ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_pet_farmer) (attribute pet_farmer) (options yes no)))
)

(defrule verdict-pet-downlow
  (relationship pet)
  (pet_really yes)
  (pet_farmer yes)
  (not (verdict))
  =>
  (assert (verdict (code v_downlow)))
)

(defrule verdict-pet-no
  (relationship pet)
  (or
    (pet_really not_exactly)
    (pet_farmer no)
  )
  (not (verdict))
  =>
  (assert (verdict (code v_absolutely_not)))
)