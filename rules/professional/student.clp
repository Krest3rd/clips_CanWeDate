(defrule ask-student-where-teach
  (category professional)
  (relationship student)
  (not (student_where_teach ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_student_where_teach) (attribute student_where_teach) (options college lower)))
)

(defrule ask-student-college-job-sucks
  (category professional)
  (relationship student)
  (student_where_teach college)
  (not (job_sucks ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_job_sucks) (attribute job_sucks) (options yes no)))
)

(defrule verdict-student-college-job-yes
  (category professional)
  (relationship student)
  (student_where_teach college)
  (job_sucks yes)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_bone)))
)

(defrule verdict-student-college-job-no
  (category professional)
  (relationship student)
  (student_where_teach college)
  (job_sucks no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_probably_better_not)))
)

(defrule ask-student-minor-check
  (category professional)
  (relationship student)
  (student_where_teach lower)
  (not (minor_check ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_minor_check) (attribute minor_check) (options yes no)))
)

(defrule verdict-student-minor-yes
  (category professional)
  (relationship student)
  (student_where_teach lower)
  (minor_check yes)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_thought_crime)))
)

(defrule verdict-student-minor-no
  (category professional)
  (relationship student)
  (student_where_teach lower)
  (minor_check no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_thought_crime)))
)