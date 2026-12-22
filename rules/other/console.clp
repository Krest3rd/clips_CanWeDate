(defrule ask-console-age
  (relationship console)
  (not (console_age ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_console_age) (attribute console_age) (options underage adult)))
)

(defrule ask-console-alone
  (relationship console)
  (console_age adult)
  (not (console_alone ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_console_alone) (attribute console_alone) (options yes no)))
)

(defrule verdict-console-yes
  (relationship console)
  (or
    (console_alone yes)
    (console_age underage)
  )
  (not (verdict))
  =>
  (assert (verdict (code v_console_yes)))
)

(defrule verdict-console-no
  (relationship console)
  (console_alone no)
  (not (verdict))
  =>
  (assert (verdict (code v_console_no)))
)
