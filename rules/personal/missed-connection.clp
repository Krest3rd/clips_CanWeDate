(defrule ask-missed-lonely
  (relationship missed_connection)
  (not (missed_lonely ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_missed_lonely) (attribute missed_lonely) (options not_at_all a_little)))
)

(defrule verdict-missed-bad-liar
  (relationship missed_connection)
  (missed_lonely not_at_all)
  (not (verdict))
  =>
  (assert (verdict (code v_bad_liar)))
)

(defrule verdict-missed-screw
  (relationship missed_connection)
  (missed_lonely a_little)
  (not (verdict))
  =>
  (assert (verdict (code v_screw)))
)
