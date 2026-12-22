(defrule ask-ghost-movie
  (category other)
  (relationship ghost)
  (not (like_ghost_movie ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_ghost_like_movie) (attribute like_ghost_movie) (options yes no)))
)

(defrule ask-ghost-if-living
  (category other)
  (relationship ghost)
  (like_ghost_movie no)
  (not (if_ghost_alive ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_if_ghost_living) (attribute if_ghost_alive) (options yes no)))
)

(defrule verdict-ghost-yes
  (category other)
  (relationship ghost)
  (or
    (like_ghost_movie yes)
    (if_ghost_alive yes)
  )
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_ghost_yes)))
)

(defrule verdict-ghost-no
  (category other)
  (relationship ghost)
  (if_ghost_alive no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_probably_better_not)))
)