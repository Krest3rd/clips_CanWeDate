(defrule ask-stalker-order
  (relationship stalker)
  (not (stalker_order ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_stalker_order) (attribute stalker_order) (options yes no)))
)

(defrule ask-stalker-only-one
  (relationship stalker)
  (stalker_order yes)
  (not (stalker_only_one ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_stalker_only_one) (attribute stalker_only_one) (options today never)))
)

(defrule verdict-stalker-left-ok
  (relationship stalker)
  (stalker_only_one today)
  (not (verdict))
  =>
  (assert (verdict (code v_left_ok)))
)

(defrule verdict-stalker-no
  (relationship stalker)
  (or
    (stalker_order no)
    (stalker_only_one never)
  )
  (not (verdict))
  =>
  (assert (verdict (code v_probably_better_not)))
)