(defrule ask-console-age
  (category other)
  (relationship console)
  (not (console_age ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_console_age) (attribute console_age) (options underage adult)))
)

(defrule ask-console-alone
  (category other)
  (relationship console)
  (console_age adult)
  (not (console_alone ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_console_alone) (attribute console_alone) (options yes no)))
)

(defrule verdict-console-yes
  (category other)
  (relationship console)
  (or
    (console_alone yes)
    (console_age underage)
  )
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_console_yes)))
)

(defrule verdict-console-no
  (category other)
  (relationship console)
  (console_alone no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_console_no)))
)
