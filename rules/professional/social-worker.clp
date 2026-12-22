(defrule ask-social-worker-kids
  (category professional)
  (relationship social_worker)
  (not (social_worker_kids ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_social_worker_kids) (attribute social_worker_kids) (options yes no)))
)

(defrule verdict-social-worker-yes
  (category professional)
  (relationship social_worker)
  (social_worker_kids yes)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_whatever_it_takes)))
)

(defrule verdict-social-worker-no
  (category professional)
  (relationship social_worker)
  (social_worker_kids no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_probably_better_not)))
)