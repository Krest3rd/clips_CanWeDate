(defrule ask-social-worker-kids
  (relationship social-worker)
  (not (social_worker_kids ?))
  (not (verdict))
=>
  (assert (ui-question (id q_social_worker_kids) (attribute social_worker_kids)))
)

(defrule verdict-social-worker-yes
  (relationship social-worker)
  (social_worker_kids yes)
  (not (verdict))
=>
  (assert (verdict (code v_whatever_it_takes)))
)

(defrule verdict-social-worker-no
  (relationship social-worker)
  (social_worker_kids no)
  (not (verdict))
=>
  (assert (verdict (code v_probably_better_not)))
)
