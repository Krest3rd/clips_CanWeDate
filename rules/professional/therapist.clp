(defrule ask-therapist-crazy
  (relationship therapist)
  (not (therapist_crazy ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_therapist_crazy) (attribute therapist_crazy) (options maybe no)))
)

(defrule verdict-therapist-no
  (relationship therapist)
  (therapist_crazy no)
  (not (verdict))
  =>
  (assert (verdict (code v_left_ok)))
)

(defrule verdict-therapist-maybe
  (relationship therapist)
  (therapist_crazy maybe)
  (not (verdict))
  =>
  (assert (verdict (code v_probably_better_not)))
)
