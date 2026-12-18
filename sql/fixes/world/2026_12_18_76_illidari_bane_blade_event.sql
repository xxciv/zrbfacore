-- Quench Illidari-Bane Blade (spell 37984, event 14143, Shadowmoon Valley): the event's "respawn gameobject" step
-- points at TDB's guid 21611, which in our dump is an Unstable Mana Crystal Crate in Eversong Woods. Our Forged
-- Illidari Bane Blade 185032 at the same spot as TDB's is guid 37364. Found by a scan after Planting the Banner.
UPDATE `event_scripts` SET `datalong`=37364 WHERE `id`=14143 AND `command`=9 AND `datalong`=21611;
