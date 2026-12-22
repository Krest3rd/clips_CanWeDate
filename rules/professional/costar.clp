(defrule ask-costar-publicity
  (relationship costar)
  (not (costar_publicity ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_costar_publicity) (attribute costar_publicity) (options yes no)))
)

(defrule verdict-costar-pattinson
  (relationship costar)
  (costar_publicity yes)
  (not (verdict))
  =>
  (assert (verdict (code v_costar_pattinson)))
)

(defrule verdict-costar-tape
  (relationship costar)
  (costar_publicity no)
  (not (verdict))
  =>
  (assert (verdict (code v_costar_tape)))
)
