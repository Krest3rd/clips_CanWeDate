(defrule ask-therapist-crazy
  (category professional)
  (relationship therapist)
  (not (therapist_crazy ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_therapist_crazy) (attribute therapist_crazy) (options maybe no)))
)

(defrule verdict-therapist-no
  (category professional)
  (relationship therapist)
  (therapist_crazy no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_left_ok)))
)

(defrule verdict-therapist-maybe
  (category professional)
  (relationship therapist)
  (therapist_crazy maybe)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_probably_better_not)))
)
