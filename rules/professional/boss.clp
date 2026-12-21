(defrule ask-boss-job-sucks
  (relationship boss_coworker)
  (not (job_sucks ?))
  (not (verdict))
=>
  (assert (ui-question (id q_job_sucks) (attribute job_sucks)))
)

(defrule verdict-job-suck-no
  (job_sucks no)
  (not (verdict))
=>
  (assert (verdict (code v_probably_better_not)))
)

(defrule verdict-job-suck-yes
  (job_sucks yes)
  (not (verdict))
=>
  (assert (verdict (code v_bone)))
)