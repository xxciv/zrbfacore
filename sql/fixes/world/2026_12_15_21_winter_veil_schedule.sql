-- World fixes: Feast of Winter Veil and its Dec 25 gifts every year (2026-12-15)
-- Found: game_event 2 (Winter Veil) and 52 (Winter Veil: Gifts) end on 2020-12-31 in the dump, so neither
-- starts on its own any more. Event 2 also drifted (fixed 365-day period from 2014-12-15).
-- Changed:
--   Event 2 follows the dates of holiday 141 in Holidays.db2 (occurence 1, holiday-schedule.patch): every
--   year Dec 16 10:00 for 404 hours (to Jan 2 06:00), the same dates the calendar shows. start_time is set to
--   2026-12-15 00:00 so this year's festival, already running, stays up through a restart.
--   Event 52 (presents under the trees in Ironforge and Orgrimmar, achievement He Knows If You've Been
--   Naughty): Dec 25 06:00 to Jan 2 06:00. It has no holiday of its own, so it keeps a 365-day period;
--   from 2028 (leap year) it opens one day early. end_time for both: end of 2037.
-- Safe to run twice.

UPDATE `game_event` SET `start_time`='2026-12-15 00:00:00', `end_time`='2037-12-31 23:59:59', `occurence`=1, `length`=24240 WHERE `eventEntry`=2;
UPDATE `game_event` SET `start_time`='2026-12-25 06:00:00', `end_time`='2037-12-31 23:59:59', `occurence`=525600, `length`=11520 WHERE `eventEntry`=52;
