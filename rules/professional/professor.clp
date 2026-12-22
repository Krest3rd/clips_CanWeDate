(defrule verdict-professor
  (category professional)
  (relationship professor)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_bone)))
)
