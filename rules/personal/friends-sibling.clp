(defrule ask-sibling-crazy
  (category personal)
  (relationship friends_sibling)
  (not (sibling_crazy ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_sibling_crazy) (attribute sibling_crazy) (options dont_think_so a_little)))
)

(defrule verdict-sibling-a-little
  (category personal)
  (relationship friends_sibling)
  (sibling_crazy a_little)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_screw)))
)

(defrule verdict-sibling-dont-think-so
  (category personal)
  (relationship friends_sibling)
  (sibling_crazy dont_think_so)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_bad_liar)))
)