(deftemplate ui-question
  (slot id (type SYMBOL))
  (slot attribute (type SYMBOL))
  (slot selection-mode (type SYMBOL) (allowed-values single multi) (default single))
  (slot empty-value (type SYMBOL) (default none))
  (multislot options (type SYMBOL))
)

(deftemplate verdict
  (slot code (type SYMBOL))
)


(defrule ask-category
  (not (category ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question
    (id q_category)
    (attribute category)
    (options professional personal other)))
)

(defrule ask-specific-other
  (category other)
  (not (relationship ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question
    (id q_specific_other)
    (attribute relationship)
    (options ghost friends_ex console pet lovebot)))
)

(defrule ask-specific-professional
  (category professional)
  (not (relationship ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question
    (id q_specific_professional)
    (attribute relationship)
    (options costar stalker therapist social_worker landlord physician boss_coworker professor student teacher)))
)

(defrule ask-personal-related
  (category personal)
  (not (is_related ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question
    (id q_are_you_related)
    (attribute is_related)
    (options yes no)))
)

(defrule ask-specific-personal
  (category personal)
  (is_related no)
  (not (relationship ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question
    (id q_specific_personal)
    (attribute relationship)
    (options missed_connection friends_sibling dealer roommate soulmate cellmate dungeon_master hs_crush)))
)