(defrule ask-landlord-city
  (category professional)
  (relationship landlord)
  (not (landlord_city ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_landlord_city) (attribute landlord_city) (options yes no)))
)

(defrule verdict-landlord-yes
  (category professional)
  (relationship landlord)
  (landlord_city yes)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_whatever_it_takes)))
)

(defrule verdict-landlord-no
  (category professional)
  (relationship landlord)
  (landlord_city no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_probably_better_not)))
)
