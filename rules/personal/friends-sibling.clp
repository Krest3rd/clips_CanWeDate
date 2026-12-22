(defrule ask-sibling-crazy
  (relationship friends_sibling)
  (not (sibling_crazy ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_sibling_crazy) (attribute sibling_crazy) (options dont_think_so a_little)))
)

(defrule verdict-sibling-a-little
  (relationship friends_sibling)
  (sibling_crazy a_little)
  (not (verdict))
  =>
  (assert (verdict (code v_screw)))
)

(defrule verdict-sibling-dont-think-so
  (relationship friends_sibling)
  (sibling_crazy dont_think_so)
  (not (verdict))
  =>
  (assert (verdict (code v_bad_liar)))
)