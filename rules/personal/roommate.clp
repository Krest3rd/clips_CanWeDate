(defrule ask-roommate-drama
  (relationship roommate)
  (not (roommate_drama ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_roommate_drama) (attribute roommate_drama) (options yes no)))
)

(defrule verdict-roommate-yes
  (relationship roommate)
  (roommate_drama yes)
  (not (verdict))
  =>
  (assert (verdict (code v_awesome_roommate)))
)

(defrule verdict-roommate-no
  (relationship roommate)
  (roommate_drama no)
  (not (verdict))
  =>
  (assert (verdict (code v_probably_better_not)))
)
