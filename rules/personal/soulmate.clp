(defrule ask-soulmate-done
  (relationship soulmate)
  (not (soulmate_done ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_soulmate_done) (attribute soulmate_done) (options yes no)))
)

(defrule verdict-soulmate-yes
  (relationship soulmate)
  (soulmate_done yes)
  (not (verdict))
  =>
  (assert (verdict (code v_give_it_a_shot)))
)

(defrule verdict-soulmate-no
  (relationship soulmate)
  (soulmate_done no)
  (not (verdict))
  =>
  (assert (verdict (code v_probably_better_not)))
)
