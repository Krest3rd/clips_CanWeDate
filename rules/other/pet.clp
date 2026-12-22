(defrule ask-pet-really
  (category other)
  (relationship pet)
  (not (pet_really ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_pet_really) (attribute pet_really) (options yes not_exactly)))
)

(defrule ask-pet-farmer
  (category other)
  (relationship pet)
  (pet_really yes)
  (not (pet_farmer ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_pet_farmer) (attribute pet_farmer) (options yes no)))
)

(defrule verdict-pet-downlow
  (category other)
  (relationship pet)
  (pet_really yes)
  (pet_farmer yes)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_downlow)))
)

(defrule verdict-pet-no
  (category other)
  (relationship pet)
  (or
    (pet_really not_exactly)
    (pet_farmer no)
  )
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_absolutely_not)))
)