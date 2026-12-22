(defrule ask-cellmate-choice
  (category personal)
  (relationship cellmate)
  (not (cellmate_choice ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_cellmate_choice) (attribute cellmate_choice) (options yes no)))
)

(defrule verdict-cellmate-yes
  (category personal)
  (relationship cellmate)
  (cellmate_choice yes)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_probably_better_not)))
)

(defrule verdict-cellmate-no
  (category personal)
  (relationship cellmate)
  (cellmate_choice no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_give_it_a_shot)))
)
