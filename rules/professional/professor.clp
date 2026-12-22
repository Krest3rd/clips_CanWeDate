(defrule verdict-professor
  (relationship professor)
  (not (verdict))
  =>
  (assert (verdict (code v_bone)))
)
