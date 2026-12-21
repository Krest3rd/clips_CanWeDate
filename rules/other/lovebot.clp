; --- Branch: Lovebot ---
(defrule ask-lovebot-japan
  (relationship lovebot)
  (not (lovebot_japan ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_lovebot_japan) (attribute lovebot_japan)))
)

(defrule ask-lovebot-move
  (relationship lovebot)
  (lovebot_japan no)
  (not (lovebot_move ?))
  (not (verdict))
=>
  (assert (ui-question (id q_lovebot_move) (attribute lovebot_move)))
)

(defrule verdict-lovebot-yes
  (relationship lovebot)
  (or
    (lovebot_japan yes)
    (lovebot_move yes)
  )
  (not (verdict))
  =>
  (assert (verdict (code v_downlow)))
)

(defrule verdict-lovebot-no
  (relationship lovebot)
  (lovebot_move no)
  (not (verdict))
  =>
  (assert (verdict (code v_absolutely_not)))
)
