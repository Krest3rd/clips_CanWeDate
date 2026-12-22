(defrule ask-student-where-teach
  (relationship student)
  (not (student_where_teach ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_student_where_teach) (attribute student_where_teach) (options college lower)))
)

(defrule ask-student-college-job-sucks
  (relationship student)
  (student_where_teach college)
  (not (job_sucks ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_job_sucks) (attribute job_sucks) (options yes no)))
)

(defrule verdict-student-college-job-yes
  (relationship student)
  (student_where_teach college)
  (job_sucks yes)
  (not (verdict))
  =>
  (assert (verdict (code v_bone)))
)

(defrule verdict-student-college-job-no
  (relationship student)
  (student_where_teach college)
  (job_sucks no)
  (not (verdict))
  =>
  (assert (verdict (code v_probably_better_not)))
)

(defrule ask-student-minor-check
  (relationship student)
  (student_where_teach lower)
  (not (minor_check ?))
  (not (verdict))
  =>
  (assert (ui-question (id q_minor_check) (attribute minor_check) (options yes no)))
)

(defrule verdict-student-minor-yes
  (relationship student)
  (student_where_teach lower)
  (minor_check yes)
  (not (verdict))
  =>
  (assert (verdict (code v_thought_crime)))
)

(defrule verdict-student-minor-no
  (relationship student)
  (student_where_teach lower)
  (minor_check no)
  (not (verdict))
  =>
  (assert (verdict (code v_thought_crime)))
)