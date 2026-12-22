(defrule verdict-teacher
  (relationship teacher)
  (not (verdict))
  =>
  (assert (verdict (code v_absolutely_not)))
)