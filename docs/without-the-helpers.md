# Without the helpers

"attempt to call a nil value (field 'is_stunned')": if your script stops with a line like that, you are in the right place.

`LIB_HEROES_DATA.helpers` was the handiest table of the framework, 99 small functions that answer one question each. On 24 December UCZone took
95 of them out. This page has a second way for 79 of those, and it says what we know about the other 16.

You lose less than it looks. How do we know that a helper is right? We asked the documented API the same thing in the same moment, thousands of
times. So for every helper we call right there is a documented call that gives the same answer, and that call is still there. Where a helper was
wrong, the documented call was the better one all along.

## Are they gone for good?

We think so. Two doors were still open, and in a demo game of 27 December we tried both:

- `LIB_HEROES_DATA.get_helpers()` makes a set of helpers for your hero, by its description. It gave a table with two entries, `get_combo_units` and
  `override_my_data`.
- `LIB_HEROES_DATA.get()` is what UCZone's own hero scripts begin with, and one of its eleven results is a table of helpers for that one script.
  It had 138 entries on 22 December and has 13 now. Those two are in it, the other 11 were never in the shared table, and nothing else is there.

The library's own errors say the same. Each of them names the line it comes from, and two old ones are still with us. One moved from line 8084 of
`1_heroes_data_system.lua` to line 3841, the other from line 4100 to line 1229. So more than four thousand lines in front of the first one are gone.
Nobody does that by accident.

Four helpers are left, and none of them is one to build on:

| Still there | What we know |
| --- | --- |
| `predict_pos` | where a hero will be. We measured it, and "he runs straight on" is as good |
| `get_target_movement_forward` | the way a unit moved last. Now and then it stops with an error, so put it into `pcall`. For the way a unit faces ask `Entity.GetRotation(unit):GetForward()` |
| `get_combo_units` | the units of a player who has more than his hero, such as Beastmaster. For most heroes it gives nil |
| `last_rotation_time` | a time in seconds and a direction, for example 93.7 and a `Vector`. We only called it on 22 December, two days before the rest of the table went |

## Is it on him?

One file of your own is all it takes. It asks nothing but the documented API, so the next build of the framework can not touch it:

```lua
-- unit_state.lua: what is on a unit, and for how long
local S = Enum.ModifierState
local unit_state = {}

-- makes a function that says whether a unit has at least one of these states
local function any_of(...)
    local states = { ... }
    return function(unit)
        for _, state in ipairs(states) do
            if NPC.HasState(unit, state) then return true end
        end
        return false
    end
end

-- makes a function that gives the seconds the longest of these states has left, and 0 without any
local function time_left(...)
    local wanted = {}
    for _, state in ipairs({ ... }) do wanted[state] = true end
    return function(unit)
        local longest = 0
        for _, seconds in pairs(NPC.GetStatesDuration(unit, wanted)) do longest = math.max(longest, seconds) end
        return longest
    end
end

unit_state.is_stunned = any_of(S.MODIFIER_STATE_STUNNED, S.MODIFIER_STATE_HEXED)
unit_state.is_rooted = any_of(S.MODIFIER_STATE_ROOTED, S.MODIFIER_STATE_FROZEN, S.MODIFIER_STATE_TETHERED)
unit_state.is_held = any_of(S.MODIFIER_STATE_STUNNED, S.MODIFIER_STATE_HEXED, S.MODIFIER_STATE_TAUNTED, S.MODIFIER_STATE_ROOTED)
unit_state.is_bkb = any_of(S.MODIFIER_STATE_DEBUFF_IMMUNE)
unit_state.is_out_of_reach = any_of(S.MODIFIER_STATE_UNSELECTABLE, S.MODIFIER_STATE_INVULNERABLE, S.MODIFIER_STATE_OUT_OF_GAME)

unit_state.stun_left = time_left(S.MODIFIER_STATE_STUNNED, S.MODIFIER_STATE_HEXED)
unit_state.held_left = time_left(S.MODIFIER_STATE_STUNNED, S.MODIFIER_STATE_HEXED, S.MODIFIER_STATE_TAUNTED, S.MODIFIER_STATE_ROOTED)

-- a good first filter for a target
function unit_state.is_interactable(unit)
    return Entity.IsAlive(unit) and not Entity.IsDormant(unit) and not unit_state.is_out_of_reach(unit)
end

-- the seconds one modifier has left, and 0 when it is not there
function unit_state.modifier_left(unit, name)
    local modifier = NPC.GetModifier(unit, name)
    return modifier and math.max(Modifier.GetDieTime(modifier) - GameRules.GetGameTime(), 0) or 0
end

return unit_state
```

`any_of` and `time_left` are functions that make functions, and the one you get back remembers the list it was made with. That is called a closure,
and it is why every question costs you one line here and not a loop of its own.

A word in capital letters in this table is a state, so STUNNED is `Enum.ModifierState.MODIFIER_STATE_STUNNED`:

| Helper | Ask this instead |
| --- | --- |
| `is_stunned` | STUNNED or HEXED, as above. With `true` behind the unit it left the hex out, and that is `NPC.IsStunned(unit)` |
| `is_hexed`, `is_disarmed`, `is_taunted` | HEXED, DISARMED, TAUNTED |
| `is_silenced` | `NPC.IsSilenced(unit)` |
| `is_rooted` | ROOTED, FROZEN or TETHERED |
| `is_magic_immune` | MAGIC_IMMUNE |
| `is_bkb` | DEBUFF_IMMUNE, which is what Black King Bar gives today |
| `is_doomed` | MUTED. It never was about Doom alone |
| `is_invulnerable`, `is_out_of_game`, `is_attack_immune` | INVULNERABLE, OUT_OF_GAME, ATTACK_IMMUNE |
| `is_unselectable`, `is_no_hp_bar` | UNSELECTABLE, NO_HEALTH_BAR |
| `is_untargetable` | UNTARGETABLE, UNTARGETABLE_ALLIED or UNTARGETABLE_ENEMY |
| `is_untargetable_to_ally`, `is_untargetable_to_enemy` | UNTARGETABLE_ALLIED, UNTARGETABLE_ENEMY. Take UNTARGETABLE in too: the helper did not, and said no for a hero nobody could target |
| `is_nonslowable`, `is_nonrootable` | UNSLOWABLE, both of them. Neither said anything about roots |
| `is_interactable` | `is_interactable` above |
| `can_move` | not `is_held`. The helper said yes in every third look at a hero who could not |
| `is_ghosted` | `NPC.HasModifier(unit, "modifier_ghost_state")`, and the same for `"modifier_necrolyte_ghost_shroud_active"` |

`XHelpers.XNPC` still has `IsAttackImmune`, `IsDisarmed`, `IsHexed`, `IsRooted` and `IsTaunted`. Each reads its one state and all five are right,
but they are shorter than `NPC.HasState` and nothing more.

Want to know whether a hero can act at all? Then `is_held` is a beginning. A fear is FEARED, a nightmare NIGHTMARED, and some pulls are only
COMMAND_RESTRICTED. In your own file that is one word more.

## For how long?

This is where the helpers were weak. They went by a list of modifiers they knew, and in our matches they said 0 for nearly half of the silences.
The documented call goes by the state:

| Helper | Take this instead |
| --- | --- |
| `stun_duration`, `hex_duration` | `time_left` of STUNNED and HEXED, of HEXED |
| `root_duration`, `silence_duration`, `taunt_duration` | `time_left` of ROOTED, of SILENCED, of TAUNTED |
| `control_duration` | `held_left` above |
| `bkb_duration`, `astral_duration` | `time_left` of DEBUFF_IMMUNE, of OUT_OF_GAME |
| `ghost_duration` | `modifier_left` of the two modifiers of `is_ghosted`, the longer one |
| `tornado_duration` | `modifier_left` of `modifier_invoker_tornado`, `modifier_eul_cyclone`, `modifier_wind_waker` and `modifier_brewmaster_storm_cyclone`, the longest |
| `modifier_duration` | `modifier_left(unit, name)` |

Two things to know. A hold can come without an end, like Pudge's hook or Riki's Smoke Screen, and then the documented calls have no time to give. So
`is_held` and `held_left` are two questions: first whether, then for how long. (For your own hero the library's record [knows some of those
times](states-and-durations.md#how-long-does-it-last).) And a unit can carry the same modifier more than once. `NPC.GetModifier` gives you one of them,
not the one that lasts longest.

Where a spell knows more than the state, such as Black Hole or Winter's Curse, is on
[states and how long they last](states-and-durations.md#how-long-does-it-last).

## What does he have?

| Helper | Ask this instead |
| --- | --- |
| `aghanim`, `shard` | `NPC.HasScepter(unit)`, `NPC.HasShard(unit)` |
| `linken_sphere` | `NPC.IsLinkensProtected(unit)`: it is there and ready |
| `mirror_shield` | `NPC.IsMirrorProtected(unit)`. No Mirror Shield came up in our games, so neither of the two ever said yes |
| `can_mirror_ability` | `XHelpers.XNPC:IsReflectsSpells(unit)` knows a Lotus Orb that is up and Anti-Mage's Counterspell. For the orb alone: `NPC.HasModifier(unit, "modifier_item_lotus_orb_active")` |
| `has_aeon` | `has_ready_item(unit, "item_aeon_disk")` below. The helper counted Shadow Shaman's Fowl Play too |
| `can_attack_in_ghost` | `NPC.GetModifierProperty(unit, Enum.ModifierFunction.MODIFIER_PROPERTY_ALWAYS_ETHEREAL_ATTACK) > 0`. Nobody we met had it |
| `item_slot_is_active` | `slot <= 5 or slot == 15 or slot == 16`: the six slots, the town portal scroll and the neutral item |
| `interrupt_ability_check` | `XHelpers.XNPC:IsChannellingAbilityOrItem(unit)`, with teleports. Without the framework `NPC.IsChannellingAbility(unit) or NPC.HasModifier(unit, "modifier_teleporting")` |

```lua
local function has_ready_item(unit, name)
    local item = NPC.GetItem(unit, name, true)            -- true: only the slots that work, not the backpack
    return item ~= nil and Ability.GetCooldown(item) <= 0  -- an item is an ability too
end
```

## Numbers

| Helper | Write this instead |
| --- | --- |
| `predict_magic_damage`, `etherials` | `damage * NPC.GetMagicalArmorDamageMultiplier(target)` |
| `predict_physic_damage` | `damage * NPC.GetArmorDamageMultiplier(target)` |
| `predict_pure_damage` | `damage` |
| `medusa_shield`, `special_hero_reduce_damage` | `damage`, unless the target has a spell that takes a part of it. Those are on [damage](damage.md) |
| `spec_armor` | `damage * (1 - percent / 100)` |
| `amplify`, `attribute` | the two functions below. For your own hero `my_hero:amplify()` and `my_hero:attribute()` are still there |
| `get_attack_range` | `NPC.GetAttackRange(unit) + NPC.GetAttackRangeBonus(unit) + NPC.GetHullRadius(unit)` |
| `get_move_speed` | `NPC.GetMoveSpeed(unit)`. The helper said 0 for a unit that stood still |
| `rotate_time` | `NPC.GetTimeToFacePosition(unit, place)`. Not `NPC.GetTimeToFace`, which said 0 in every look we have |
| `projectile_travel_time` | `distance / speed + NPC.GetTimeToFacePosition(unit, place)`. The helper put 0.15 seconds on top |
| `skill_cast_time` | `GameRules.GetGameTime() - Ability.GetCastStartTime(spell)` while `Ability.IsInAbilityPhase(spell)`, and 0 at any other time |
| `value` | `Ability.GetLevelSpecialValueFor(spell, key)` |
| `is_day_time` | `XHelpers.xutil:IsDayTime()`, or the function below |
| `is_local_hero_hud` | `LIB_RENDER.is_local_hero_hud()`, or `Player.GetSelectedUnits(Players.GetLocal())[1] == me` |

```lua
-- what your spells are multiplied with: 1.10 with a Kaya and Sange
local function amplify(unit)
    local unique = Enum.ModifierFunction.MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE_UNIQUE
    return 1 + (NPC.GetBaseSpellAmp(unit) + (NPC.GetModifierProperty(unit, unique) or 0)) / 100
end

-- the points of the main attribute, and of all three for a universal hero
local function attribute(hero)
    local A, main = Enum.Attributes, Hero.GetPrimaryAttribute(hero)
    local strength, agility, intellect = Hero.GetStrengthTotal(hero), Hero.GetAgilityTotal(hero), Hero.GetIntellectTotal(hero)
    if main == A.DOTA_ATTRIBUTE_STRENGTH then return strength end
    if main == A.DOTA_ATTRIBUTE_AGILITY then return agility end
    if main == A.DOTA_ATTRIBUTE_INTELLECT then return intellect end
    return strength + agility + intellect
end

local function is_day_time()
    if GameRules.IsTemporaryNight() or GameRules.IsNightstalkerNight() then return false end
    local time = GameRules.GetTimeOfDay()                  -- 0 is midnight, 0.5 is noon
    return GameRules.IsTemporaryDay() or (time >= 0.25 and time < 0.75)
end
```

## Places and shapes

The documented `Vector` does a good part of it: `a:Distance(b)` for `dist_to`, `a:Distance2D(b)` for `dist_to_2d`, `place:IsInRange2D(middle, radius)`
for `point_in_aoe_skill_area` and `direction:ToAngle()` for `to_angle`. The rest is plain geometry. It is a good thing to have written once, and here
it is, with the name of the helper behind each:

```lua
-- geometry.lua: everything on the map plane, so the height is left out
local geometry = {}

-- vector_mult: above 0 when b points to the left of a, below 0 when it points to the right, 0 when they are in one line
function geometry.cross(a, b) return a.x * b.y - a.y * b.x end

-- closest_point_on_line: the place between a and b that is nearest to p
function geometry.closest_on_line(a, b, p)
    local line, to = b - a, p - a
    local length = line:Length2DSqr()
    if length == 0 then return a end
    return a + line * math.max(0, math.min(1, to:Dot2D(line) / length))
end

-- point_in_linear_skill_area: would a spell from a to b with this radius touch p?
function geometry.on_the_line(a, b, radius, p)
    return geometry.closest_on_line(a, b, p):IsInRange2D(p, radius)
end

-- find_segment_intersection: where the piece from a to b crosses the one from c to d, or nil
function geometry.crossing(a, b, c, d)
    local first, second, between = b - a, d - c, c - a
    local under = geometry.cross(first, second)
    if under == 0 then return nil end                      -- side by side, or one of them has no length
    local on_first, on_second = geometry.cross(between, second) / under, geometry.cross(between, first) / under
    if on_first < 0 or on_first > 1 or on_second < 0 or on_second > 1 then return nil end
    return a + first * on_first
end

-- find_intersection_ray_to_circle: the first place where a ray meets a circle, or nil. `way` has to have the length 1
function geometry.ray_to_circle(from, way, middle, radius)
    local to = middle - from
    local along = to:Dot2D(way)                            -- how far down the ray the middle is
    local beside = geometry.cross(way, to)                 -- and how far off to the side
    if math.abs(beside) > radius then return nil end
    local half = math.sqrt(radius * radius - beside * beside)
    local distance = along - half
    if distance < 0 then distance = along + half end       -- you stand inside the circle, so this is the way out
    if distance < 0 then return nil end                    -- the circle is behind you
    return from + way * distance
end

-- is_in_polygon: walk around the shape and count the sides to the right of p. An odd number means inside
function geometry.inside(p, corners)
    local inside, last = false, corners[#corners]
    for _, corner in ipairs(corners) do
        if (corner.y > p.y) ~= (last.y > p.y)
            and p.x < corner.x + (last.x - corner.x) * (p.y - corner.y) / (last.y - corner.y) then
            inside = not inside
        end
        last = corner
    end
    return inside
end

-- calculate_average_point: the middle of a list of places
function geometry.middle(places)
    local sum = Vector(0, 0, 0)
    for _, place in ipairs(places) do sum = sum + place end
    return sum * (1 / #places)
end

-- get_path_distance: how far it is on foot
function geometry.way_on_foot(from, to)
    local length, last = 0, from
    for _, corner in ipairs(GridNav.BuildPath(from, to)) do
        length, last = length + last:Distance2D(corner), corner
    end
    return length
end

return geometry
```

Two of them are a little better than what they replace. `find_intersection_ray_to_circle` took the ray for a whole line, so a circle behind you
counted as a hit. And how `point_in_linear_skill_area` handled the width we never found out, we had only tested the length.

`find_average_point` and `find_best_point` looked for the place where a spell hits most heroes. The framework's own class for that is still there and
works in the demo game: [`AoEPositioner`](first-calls.md#an-area-spell-aoepositioner).

## Plain arithmetic

| Helper | Write this instead |
| --- | --- |
| `math_clamp` | `math.max(low, math.min(high, x))` |
| `math_round` | `math.floor(x / step) * step`. It always rounded down. To the nearest step it is `math.floor(x / step + 0.5) * step` |
| `get_sign` | `x > 0 and 1 or x < 0 and -1 or 0` |
| `normalize_yaw` | `(angle + 180) % 360 - 180`: 270 becomes -90. It works for any number of turns |
| `generate_combinations`, `generate_combinations_with_element` | the function below. For the second one take the element out, pick from the rest and put it back into every pick |

```lua
-- every way to pick `count` entries out of a list
local function pick(list, count, from, chosen, all)
    from, chosen, all = from or 1, chosen or {}, all or {}
    if #chosen == count then
        all[#all + 1] = { table.unpack(chosen) }           -- a copy, because `chosen` goes on changing
        return all
    end
    for i = from, #list do
        chosen[#chosen + 1] = list[i]
        pick(list, count, i + 1, chosen, all)
        chosen[#chosen] = nil                              -- take it back and try the next one
    end
    return all
end
```

Choose, go deeper, take it back: that is backtracking, and the same few lines find the best order of three spells or the best two of five targets.
`generate_combinations` gave its answer as texts like `"12"` and `"112"`, and with ten entries or more nobody can tell 1 and 12 from 11 and 2.

## The ones without a second way

**Nothing documented says the same.** These eight gave answers, and we had nothing to hold them against. So we can not tell you what they were worth,
nor what to write instead: `blind_amount`, `calc_safe_pos`, `can_attack`, `hero_damage_amp`, `is_basic_dispeling`, `is_dispeling_buffs`,
`is_savable`, `is_strong_dispeling`. For dispels the framework still has `XHelpers.XNPC:DispelsBuffs` and `XHelpers.XNPC:DispelsDebuffs`, and
those are just as untested.

**Nobody has called these:** `auto_stack`, `delay_call`, `delay_call_ex`, `find_box_point`, `get_aftershock_range`, `homing_projectile_time`, `pma` and
`scan_average_point`. Some start something, some take an argument whose shape is written nowhere, and `get_aftershock_range` waited for an Earthshaker
with his spell learned. For a call that has to wait you need no library anyway:

```lua
local waiting = {}

local function later(seconds, what)
    waiting[#waiting + 1] = { at = GameRules.GetGameTime() + seconds, what = what }
end

-- once in every OnUpdate
local function run_what_is_due()
    for i = #waiting, 1, -1 do                             -- from the back, because entries are taken out on the way
        if waiting[i].at <= GameRules.GetGameTime() then table.remove(waiting, i).what() end
    end
end
```

## What to take along

Every helper on this page stood for one line of documented API, or for ten lines of school geometry. That is comfortable until the day it is
gone, and then the script is dead in fifty places. Put such lines into a file of your own, and keep the framework for what the API can not
do: [when the framework changes](when-the-framework-changes.md) shows the pattern, and [damage](damage.md) and [game data](game-data.md) are
where it is worth it most.

What each helper was tested with, and in how many looks, stands in its check in [helpers](../framework/LIB_HEROES_DATA/helpers.lua).
