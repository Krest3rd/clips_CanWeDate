(defrule verdict-hs-crush
  (relationship hs_crush)
  (not (verdict))
  =>
  (assert (verdict (code v_disgust_me)))
)
