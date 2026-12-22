(defrule ask-stalker-order
  (category professional)
  (relationship stalker)
  (not (stalker_order ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_stalker_order) (attribute stalker_order) (options yes no)))
)

(defrule ask-stalker-only-one
  (category professional)
  (relationship stalker)
  (stalker_order yes)
  (not (stalker_only_one ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_stalker_only_one) (attribute stalker_only_one) (options today never)))
)

(defrule verdict-stalker-left-ok
  (category professional)
  (relationship stalker)
  (stalker_only_one today)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_left_ok)))
)

(defrule verdict-stalker-no
  (category professional)
  (relationship stalker)
  (or
    (stalker_order no)
    (stalker_only_one never)
  )
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_probably_better_not)))
)