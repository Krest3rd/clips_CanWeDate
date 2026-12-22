(defrule ask-dealer-high
  (relationship dealer)
  (not (dealer_high ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_dealer_high) (attribute dealer_high) (options yes no)))
)

(defrule verdict-dealer-yes
  (relationship dealer)
  (dealer_high yes)
  (not (verdict))
  =>
  (assert (verdict (code v_screw)))
)

(defrule verdict-dealer-no
  (relationship dealer)
  (dealer_high no)
  (not (verdict))
  =>
  (assert (verdict (code v_probably_better_not)))
)
