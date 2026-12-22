(defrule ask-ex-how-long
  (category other)
  (relationship friends_ex)
  (not (ex_how_long ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_ex_how_long) (attribute ex_how_long) (options didnt awhile)))
)

(defrule ask-ex-friendly
  (category other)
  (relationship friends_ex)
  (ex_how_long awhile)
  (not (ex_friendly ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_ex_friendly) (attribute ex_friendly) (options friends enemies)))
)

(defrule verdict-ex-clear
  (category other)
  (relationship friends_ex)
  (ex_friendly friends)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_ex_clear)))
)

(defrule verdict-ex-no
  (category other)
  (relationship friends_ex)
  (or
    (ex_friendly enemies)
    (ex_how_long didnt)
  )
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_absolutely_not)))
)
