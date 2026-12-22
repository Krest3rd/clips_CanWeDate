(defrule ask-roommate-drama
  (category personal)
  (relationship roommate)
  (not (roommate_drama ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_roommate_drama) (attribute roommate_drama) (options yes no)))
)

(defrule verdict-roommate-yes
  (category personal)
  (relationship roommate)
  (roommate_drama yes)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_awesome_roommate)))
)

(defrule verdict-roommate-no
  (category personal)
  (relationship roommate)
  (roommate_drama no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_probably_better_not)))
)
