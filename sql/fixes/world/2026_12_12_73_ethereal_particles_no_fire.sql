-- The Fallen Exarch 10915 (Four, 2026-12-12): the Auchenai Coffin burns before anyone touches it.
-- The fire is not the coffin: Ethereal Particles 184807 (a spell focus over the coffin, 17 spawns in the
-- Bone Wastes) has Data2 = linked trap 178673 "Consuming Flames Trap" (lowpolyfire.m2, casts Building
-- Fire 21650), so the core spawns a burning trap with every copy. TDB 8.3.7 carries the same template
-- value, but the object is named and modelled as floating nether particles (netherstorm_particles.m2)
-- and the real fire objects are "Consuming Flames" 178672/184743. Four: the coffin should not be on fire.
-- Cleared the linked trap; the particles stay.
UPDATE `gameobject_template` SET `Data2`=0 WHERE `entry`=184807 AND `Data2`=178673;
