# When the framework changes

UCZone changes its framework without telling anyone. The definitions are a picture of one day, and so are the checks in them. This guide is
for the day the two do not fit any more: what we have seen happen, how you notice it, and how to write a script that keeps running.

## What happened on 24 December

Between our last match of 23 December and the first one of the next day a new build came out, and a second one before the games of that evening.
Nothing on the screen said so, we know it from the logs.

**The first build** took a lot away:

- **The helper table was nearly empty.** `LIB_HEROES_DATA.helpers` held 112 functions the day before and 6 from then on. The lists `enemies` and
  `teammates` were missing too, with some twenty other parts of `LIB_HEROES_DATA`. In all, 111 functions of the definitions were gone, and by
  the games before 58 of them are right.
- **Some functions moved.** `predict_magic_damage`, `predict_physic_damage` and `predict_pure_damage` stood in `GTD` instead, and
  `is_local_hero_hud` in `LIB_RENDER`.
- **Some kept their name and changed their answer.** `XHelpers.XNPC:GetTurnTime` had followed one formula in all 26,921 looks we had. Now it said
  0.2 seconds for a quarter turn, with every hero we have met since and whatever his turn rate. No error and no missing name, only another
  number. That is the kind of change you notice last.
- **New ones came.** 35 functions were new in their tables, the ones that moved among them.

**The second build** went on from there:

- **`ZHelpers` was gone, the whole table.** It is the library that had asked for one of the missing helpers and stopped with the same error
  24,032 times during the first match of that day.
- **The damage library got 75 new functions:** a clock for your own attack, the heals that are on their way, a forecast of what comes in. We
  know the names and nothing else. They are at the end of [LIB_DAMAGE_PREDICTION](../framework/LIB_DAMAGE_PREDICTION.lua).
- **Another answer changed.** `LIB_DAMAGE_PREDICTION.rotate_time_to_attack` gave a time that grew with the angle. Now it counts in whole ticks of
  the server: 0, 0.033, 0.067, 0.1 or 0.133 seconds.
- **The helper table stayed empty**, and the two lists stayed away.

The rest went on as before in both builds: the record of your own hero, the modules of `XHelpers`, `KV_LIB`, the damage calculator, the health
forecast, the creep managers and Roshan. And of course the documented API.

**Is that how it is from now on?** Yes, as far as anybody can tell from outside. After the first match of that day there were two ways to read it.
Either the helpers were gone for good, or the library did not get itself ready in that one session. We have fourteen more starts of Dota since, two
on the same evening, one on 26 December, six on the 27th and five on the 28th, and the table was as empty in every one. The library that kept
stopping with an error was not repaired either, it was taken out. That is no accident any more, that is somebody cleaning up.

Two doors were still open. The scripts UCZone ships for single heroes do not take the shared helper table, they ask `LIB_HEROES_DATA.get()` for one of
their own. And `LIB_HEROES_DATA.get_helpers()` builds a set of helpers, by the words of the definitions. On 27 December we opened both in a demo game,
and the helpers are behind neither. What to write instead, helper by helper: [without the helpers](without-the-helpers.md).

So the check of each of these functions says **Not there since 24 December.** and keeps what the games before have shown.

## How to notice it

The version text is no help. `LIB_HEROES_DATA.version_date` said the same in every log we have. These four do help:

**Count.** The number of entries in a table is the cheapest fingerprint there is. Write it into the log once when a match begins:

```lua
local function entries(t)
    local count = 0
    for _ in pairs(type(t) == "table" and t or {}) do count = count + 1 end
    return count
end

local data = LIB_HEROES_DATA or {}
Log.Write(("framework: LIB_HEROES_DATA %d, helpers %d, GTD %d, ZHelpers %d"):format(
    entries(data), entries(data.helpers), entries(GTD), entries(ZHelpers)))
```

It would have said 72, 127, 16 and 19 on 23 December, 49, 2, 22 and 19 in the first match of the next day, and 49, 2, 22 and 0 that evening. (Only one
of the 2 is a function. The other five that are left of the helpers stand in a table behind this one, and `pairs` does not go there.) One entry more
or less means nothing, and `LIB_DAMAGE_PREDICTION` is not in the line because its own entries grow while a match goes on.

**Read the line numbers.** An error that is raised inside the framework names the file and the line. `XHelpers.XNPC:GetAbilitiesByName` has a bug
and raises the same error in every build. It was line 16965 of `8_xlib_bundled.lua` until 23 December and line 16936 on the 24th. The same bug on
another line means another file. The other way round it says less: the second build of that day did not touch this file, so the line stayed.

How far the line moves tells you how much is gone. `get_target_movement_forward` trips over the same thing now and then, at line 4100 of
`1_heroes_data_system.lua` on 23 December and at line 1229 the next evening. That is nearly three thousand lines less in front of one spot, so somebody had
cut the helpers out of the file, and no first call would bring them back. The number stood in our own log that night. We looked at it three days later.

**Read the line of the damage library.** When it loads it writes its own number into `debug.log`, for example
`[dp_load] 6_damage_prediction.lua rev=520`. That was the number in every log from 18 December to the first match of the 24th, and in the evening it
was 579. It speaks for this one file only. The build that took the helpers away had left the number as it was.

**Let a script look.** It goes through every table of the framework once and writes the names into the log. Do that in a match before and in
a match after, compare the two lists, and you see what came and what went.

None of the four sees a function that kept its name and changed its answer. For that somebody has to hold the answer against something he
trusts, and that is what the match probe is for: [how it was tested](how-it-was-tested.md).

## How to write a script that keeps running

### Ask for the function, not for the table

```lua
local helpers = LIB_HEROES_DATA and LIB_HEROES_DATA.helpers

if helpers and helpers.is_stunned(enemy) then end                             -- an error since 24 December
if helpers and helpers.is_stunned and helpers.is_stunned(enemy) then end      -- no error on any day
```

The table is still there and the function is not. With `ZHelpers` the table itself is gone, so ask for both, as the second line does. And ask right
before the call and not once when your file loads, because [a name can come later](script-environment.md#a-name-can-come-later) as well.

### Put the framework behind functions of your own

Do not spread framework calls all over your script. Give each question a function of your own, all of them in one file, and let the rest of the
script call those:

```lua
-- unit_state.lua: the only file of the script that knows there is a framework
local unit_state = {}

function unit_state.is_stunned(unit)
    local helpers = LIB_HEROES_DATA and LIB_HEROES_DATA.helpers
    if helpers and helpers.is_stunned then
        local ok, answer = pcall(helpers.is_stunned, unit)
        if ok and answer ~= nil then return answer end
    end
    -- the documented way: the library counts a hex as a stun, so we do that too
    return NPC.IsStunned(unit) or NPC.HasState(unit, Enum.ModifierState.MODIFIER_STATE_HEXED)
end

return unit_state
```

The pattern has a name, adapter, and it is worth knowing far beyond Dota: whatever you do not control gets one door into your program. When the
next build comes you open one file. And until you find the time the script goes on, because the last line needs nothing but the documented API.
The `pcall` is for errors inside the library: one of them costs you one answer then, and not the whole update.

### Then ask whether you need the framework there at all

Look at that function again. Its last line does the whole job. When the documented API has the answer, take it and leave the framework out. It is
written down, and it was there on every day we looked. For the parts that are missing since 24 December that goes a long way:

| Missing since then | What answers the same question |
| --- | --- |
| 95 of the 99 functions of `LIB_HEROES_DATA.helpers` | a page of its own, helper by helper: [without the helpers](without-the-helpers.md) |
| `LIB_HEROES_DATA.enemies`, `teammates` | `Heroes.GetAll()` and `Entity.IsSameTeam(me, hero)` |
| `AoEPositioner:find_best_position_for_target(place, target)` | `AoEPositioner:get_best_position_for(target)`, which is still there |
| `ZHelpers:is_enemy_near(place, radius)` | `Heroes.InRadius(place, radius, Entity.GetTeamNum(me), Enum.TeamType.TEAM_ENEMY)`, for the ones in sight |
| `ZHelpers:get_status_resistance(unit)` | `XHelpers.XNPC:GetStatusResistance(unit)`, in percent |
| `ZHelpers:is_in_aoe_area`, `is_in_linear_area` | the [shapes](without-the-helpers.md#places-and-shapes) on that same page |

For any other function look at its check. Where that says **Same as** and names a documented call, you have your second way.

The framework is worth the trouble where the API has nothing: the damage a spell will do, the gold of a creep, the wave a creep walks in, the values
of a spell nobody has learned yet. Keep it for those, and decide for each of them what your script does on a day without an answer. To do nothing is
often fine. To take nil for a 0 never is.

### Hold the answer against something you know

A function that stays can still change what it says. Where a wrong number would hurt, test it once at the beginning of a match. The turn time
is the example we have:

```lua
-- true while GetTurnTime goes by 0.03 x angle / turn rate, with the angle in radians
local function turn_time_as_before(unit)
    local npc = XHelpers and XHelpers.XNPC
    if not (npc and npc.GetTurnTime) then return false end
    local ok, seconds = pcall(npc.GetTurnTime, npc, unit, 90)
    return ok and type(seconds) == "number" and math.abs(seconds - 0.03 * math.rad(90) / NPC.GetTurnRate(unit)) < 0.004
end
```

Up to 23 December that was true for every hero we looked at, and since 24 December for none.

For the turn itself you need no framework: `NPC.GetTimeToFacePosition(unit, place)` has it. Its neighbour `NPC.GetTimeToFace(unit, target)`
looks handier, because it takes a unit and not a place. It gave 0 in every look we have, more than twenty thousand of them, while the other
one had a time to report in nine of ten. So the documented side wants to be tested too. Our own notes had that wrong for three days.

## When it has happened

1. Find out what is gone. The fourth of the ways above tells you by name.
2. Go through your one file. For each function that is gone the second way is in use already, so nothing burns. A function that moved can be asked
   at both places:

   ```lua
   local helpers = LIB_HEROES_DATA and LIB_HEROES_DATA.helpers or {}
   local predict = GTD and GTD.predict_magic_damage or helpers.predict_magic_damage
   ```

3. Look at the numbers you lean on. The checks in the definitions are from the days before.
4. Do not rewrite everything on the first day. The framework's files changed five times in the eight days up to 24 December, and three of these
   times nobody would have noticed. In the four days after that they did not change once. What one session shows can be over with the next
   build: the library that stopped with an error in the first match of 24 December was gone in the evening.
