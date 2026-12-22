(defrule ask-soulmate-done
  (category personal)
  (relationship soulmate)
  (not (soulmate_done ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_soulmate_done) (attribute soulmate_done) (options yes no)))
)

(defrule verdict-soulmate-yes
  (category personal)
  (relationship soulmate)
  (soulmate_done yes)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_give_it_a_shot)))
)

(defrule verdict-soulmate-no
  (category personal)
  (relationship soulmate)
  (soulmate_done no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_probably_better_not)))
)
