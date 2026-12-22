(defrule verdict-teacher
  (category professional)
  (relationship teacher)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_absolutely_not)))
)