(defrule ask-physician-health
  (category professional)
  (relationship physician)
  (not (physician_health ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_physician_health) (attribute physician_health) (options yes no)))
)

(defrule verdict-physician-yes
  (category professional)
  (relationship physician)
  (physician_health yes)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_probably_better_not)))
)

(defrule verdict-physician-no
  (category professional)
  (relationship physician)
  (physician_health no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_left_ok)))
)
