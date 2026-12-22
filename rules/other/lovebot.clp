(defrule ask-lovebot-japan
  (category other)
  (relationship lovebot)
  (not (lovebot_japan ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_lovebot_japan) (attribute lovebot_japan) (options yes no)))
)

(defrule ask-lovebot-move
  (category other)
  (relationship lovebot)
  (lovebot_japan no)
  (not (lovebot_move ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_lovebot_move) (attribute lovebot_move) (options yes no)))
)

(defrule verdict-lovebot-yes
  (category other)
  (relationship lovebot)
  (or
    (lovebot_japan yes)
    (lovebot_move yes)
  )
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_downlow)))
)

(defrule verdict-lovebot-no
  (category other)
  (relationship lovebot)
  (lovebot_move no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_absolutely_not)))
)
