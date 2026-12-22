(defrule verdict-hs-crush
  (category personal)
  (relationship hs_crush)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_disgust_me)))
)
