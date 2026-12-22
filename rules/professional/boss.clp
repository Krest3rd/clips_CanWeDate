(defrule ask-boss-job-sucks
  (category professional)
  (relationship boss_coworker)
  (not (job_sucks ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_job_sucks) (attribute job_sucks) (options yes no)))
)

(defrule verdict-job-sucks-no
  (category professional)
  (relationship boss_coworker)
  (job_sucks no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_probably_better_not)))
)

(defrule verdict-job-sucks-yes
  (category professional)
  (relationship boss_coworker)
  (job_sucks yes)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_bone)))
)
