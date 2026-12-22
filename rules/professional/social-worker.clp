(defrule ask-social-worker-kids
  (relationship social_worker)
  (not (social_worker_kids ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_social_worker_kids) (attribute social_worker_kids) (options yes no)))
)

(defrule verdict-social-worker-yes
  (relationship social_worker)
  (social_worker_kids yes)
  (not (verdict))
  =>
  (assert (verdict (code v_whatever_it_takes)))
)

(defrule verdict-social-worker-no
  (relationship social_worker)
  (social_worker_kids no)
  (not (verdict))
  =>
  (assert (verdict (code v_probably_better_not)))
)