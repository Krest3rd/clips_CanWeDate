(defrule ask-dealer-high
  (category personal)
  (relationship dealer)
  (not (dealer_high ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_dealer_high) (attribute dealer_high) (options yes no)))
)

(defrule verdict-dealer-yes
  (category personal)
  (relationship dealer)
  (dealer_high yes)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_screw)))
)

(defrule verdict-dealer-no
  (category personal)
  (relationship dealer)
  (dealer_high no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_probably_better_not)))
)
