(defrule ask-landlord-city
  (relationship landlord)
  (not (landlord_city ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_landlord_city) (attribute landlord_city) (options yes no)))
)

(defrule verdict-landlord-yes
  (relationship landlord)
  (landlord_city yes)
  (not (verdict))
  =>
  (assert (verdict (code v_whatever_it_takes)))
)

(defrule verdict-landlord-no
  (relationship landlord)
  (landlord_city no)
  (not (verdict))
  =>
  (assert (verdict (code v_probably_better_not)))
)
