(defrule ask-physician-health
  (relationship physician)
  (not (physician_health ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_physician_health) (attribute physician_health) (options yes no)))
)

(defrule verdict-physician-yes
  (relationship physician)
  (physician_health yes)
  (not (verdict))
  =>
  (assert (verdict (code v_probably_better_not)))
)

(defrule verdict-physician-no
  (relationship physician)
  (physician_health no)
  (not (verdict))
  =>
  (assert (verdict (code v_left_ok)))
)
