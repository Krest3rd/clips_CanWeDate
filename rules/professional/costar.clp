(defrule ask-costar-publicity
  (category professional)
  (relationship costar)
  (not (costar_publicity ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_costar_publicity) (attribute costar_publicity) (options yes no)))
)

(defrule verdict-costar-pattinson
  (category professional)
  (relationship costar)
  (costar_publicity yes)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_costar_pattinson)))
)

(defrule verdict-costar-tape
  (category professional)
  (relationship costar)
  (costar_publicity no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_costar_tape)))
)
