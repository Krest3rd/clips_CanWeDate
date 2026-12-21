(defrule ask-therapist-crazy
  (relationship therapist)
  (not (therapist_crazy ?))
  (not (verdict))
=>
  (assert (ui-question (id q_therapist_crazy) (attribute therapist_crazy)))
)

(defrule verdict-therapist-crazy
  (relationship therapist)
  (therapist_crazy no)
  (not (verdict))
=>
  (assert (verdict (code v_left_ok)))
)

(defrule verdict-therapist-crazy
  (relationship therapist)
  (therapist_crazy yes)
  (not (verdict))
=>
  (assert (verdict (code v_probably_better_not)))
)
