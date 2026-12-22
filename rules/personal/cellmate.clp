(defrule ask-cellmate-choice
  (relationship cellmate)
  (not (cellmate_choice ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_cellmate_choice) (attribute cellmate_choice) (options yes no)))
)

(defrule verdict-cellmate-yes
  (relationship cellmate)
  (cellmate_choice yes)
  (not (verdict))
  =>
  (assert (verdict (code v_probably_better_not)))
)

(defrule verdict-cellmate-no
  (relationship cellmate)
  (cellmate_choice no)
  (not (verdict))
  =>
  (assert (verdict (code v_give_it_a_shot)))
)
