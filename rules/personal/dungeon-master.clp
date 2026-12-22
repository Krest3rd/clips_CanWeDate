(defrule verdict-dungeon-master
  (category personal)
  (relationship dungeon_master)
  (not (verdict (code ?)))
  =>
  (assert (verdict (code v_dungeon_master)))
)
