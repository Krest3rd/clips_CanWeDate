(defrule ask-ghost-movie
  (relationship ghost)
  (not (like_ghost_movie ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_ghost_like_movie) (attribute like_ghost_movie) (options yes no)))
)

(defrule ask-ghost-if-living
  (relationship ghost)
  (like_ghost_movie no)
  (not (if_ghost_alive ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_if_ghost_living) (attribute if_ghost_alive) (options yes no)))
)

(defrule verdict-ghost-yes
  (relationship ghost)
  (or
    (like_ghost_movie yes)
    (if_ghost_alive yes)
  )
  (not (verdict))
  =>
  (assert (verdict (code v_ghost_yes)))
)

(defrule verdict-ghost-no
  (relationship ghost)
  (if_ghost_alive no)
  (not (verdict))
  =>
  (assert (verdict (code v_probably_better_not)))
)