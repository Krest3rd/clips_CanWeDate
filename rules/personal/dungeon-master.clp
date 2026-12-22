(defrule verdict-dungeon-master
  (relationship dungeon_master)
  (not (verdict))
  =>
  (assert (verdict (code v_dungeon_master)))
)
