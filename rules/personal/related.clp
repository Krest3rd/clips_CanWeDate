(defrule ask-related-blood
  (category personal)
  (is_related yes)
  (not (related_blood ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_related_blood) (attribute related_blood) (options yes no)))
)

(defrule ask-related-type-blood
  (category personal)
  (is_related yes)
  (related_blood yes)
  (not (related_type ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question
    (id q_related_type_blood)
    (attribute related_type)
    (options close_family second_cousin)))
)

(defrule ask-related-type-nonblood
  (category personal)
  (is_related yes)
  (related_blood no)
  (not (related_type ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question
    (id q_related_type_nonblood)
    (attribute related_type)
    (options brothers_wifes_cousin step_adopted)))
)

(defrule verdict-close-family
  (category personal)
  (is_related yes)
  (related_blood yes)
  (related_type close_family)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_absolutely_not)))
)

(defrule verdict-brothers-wifes-cousin
  (category personal)
  (is_related yes)
  (related_blood no)
  (related_type brothers_wifes_cousin)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_make_it_happen)))
)

(defrule ask-step-parents-married
  (category personal)
  (is_related yes)
  (related_blood no)
  (related_type step_adopted)
  (not (step_parents_married ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_step_parents_married) (attribute step_parents_married) (options yes no)))
)

(defrule ask-step-woody-allen
  (category personal)
  (is_related yes)
  (related_blood no)
  (related_type step_adopted)
  (step_parents_married yes)
  (not (step_woody_allen ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_step_woody_allen) (attribute step_woody_allen) (options yes no)))
)

(defrule verdict-step-woody-yes
  (category personal)
  (is_related yes)
  (related_blood no)
  (related_type step_adopted)
  (step_parents_married yes)
  (step_woody_allen yes)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_make_it_happen)))
)

(defrule verdict-step-woody-no
  (category personal)
  (is_related yes)
  (related_blood no)
  (related_type step_adopted)
  (step_parents_married yes)
  (step_woody_allen no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_absolutely_not)))
)

(defrule ask-step-grow-up
  (category personal)
  (is_related yes)
  (related_blood no)
  (related_type step_adopted)
  (step_parents_married no)
  (not (step_grow_up ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_step_grow_up) (attribute step_grow_up) (options yes no)))
)

(defrule verdict-step-grow-up-yes
  (category personal)
  (is_related yes)
  (related_blood no)
  (related_type step_adopted)
  (step_parents_married no)
  (step_grow_up yes)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_absolutely_not)))
)

(defrule verdict-step-grow-up-no
  (category personal)
  (is_related yes)
  (related_blood no)
  (related_type step_adopted)
  (step_parents_married no)
  (step_grow_up no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_downlow)))
)

(defrule ask-cousin-in-love
  (category personal)
  (is_related yes)
  (related_blood yes)
  (related_type second_cousin)
  (not (cousin_in_love ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_cousin_in_love) (attribute cousin_in_love) (options in_love desperate)))
)

(defrule verdict-cousin-desperate
  (category personal)
  (is_related yes)
  (related_blood yes)
  (related_type second_cousin)
  (cousin_in_love desperate)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_hang_in_there)))
)

(defrule ask-cousin-rural
  (category personal)
  (is_related yes)
  (related_blood yes)
  (related_type second_cousin)
  (cousin_in_love in_love)
  (not (cousin_rural ?))
  (not (verdict (code ?)))
  =>
  (assert (ui-question (id q_cousin_rural) (attribute cousin_rural) (options yes no)))
)

(defrule verdict-cousin-rural-yes
  (category personal)
  (is_related yes)
  (related_blood yes)
  (related_type second_cousin)
  (cousin_in_love in_love)
  (cousin_rural yes)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_downlow)))
)

(defrule verdict-cousin-rural-no
  (category personal)
  (is_related yes)
  (related_blood yes)
  (related_type second_cousin)
  (cousin_in_love in_love)
  (cousin_rural no)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_hang_in_there)))
)