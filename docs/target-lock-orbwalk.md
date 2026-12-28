# Target, lock and orb walker

Three things every hero script needs: pick somebody, stay on them, and attack without wasting time between the attacks. The framework
has all three, and they work for a script of your own. The build of 24 December took the helpers away and left these alone.

What stands here is from demo games with Lion, one on 22 December and two on the 27th.

## Pick a target

```lua
local me = LIB_HEROES_DATA.my_hero
local target = LIB_HEROES_DATA.get_target(me, nil, nil, nil, true)
```

The answer was the enemy hero nearest to the cursor, in 18 of 18 looks on the first day and in 37 of 37 on the second. It is the same one
`Input.GetNearestHeroToCursor` gives, with one difference: it follows the player's settings in the menu. "Search Range" stood on 800 there,
and that is counted from the cursor. The farthest hero it took was 791 units away from it, and with nobody nearer than 805 it gave nil.

**The fifth argument matters.** It is called `ignore_ts_move`. Without `true` there, the selector walks your hero towards the cursor
while it finds nobody. In our test that was 444 units in four looks.

## Keep it

```lua
target = LIB_HEROES_DATA.get_target(me, nil, target, nil, true)
```

Hand the last answer back as the third argument. The same hero came back in all 57 looks of the two days, also with the mouse on the
other enemy and from beyond the search range. The style in the menu stood on "Locked". The other style, "Free", is not tested, and neither
is what ends a lock: death, fog or distance. So check `Entity.IsAlive(target)` yourself.

## Leave somebody out

```lua
local target = LIB_HEROES_DATA.get_target(me, nil, nil, nil, true, { enemy_i_do_not_want })
```

The sixth argument is a plain list of units. A table with the units as keys was ignored. The fourth argument, `includes`, restricted
nothing in either shape.

## Attack and move in between

```lua
local settings = {}                      -- keep this table between the calls

function OnUpdate()
    if target and key_is_down then
        LIB_HEROES_DATA.orb_walker(Heroes.GetLocal(), target, settings, true, 3)
    end
end
```

Call it on every update. It made 46 attacks for us in close to 1,200 calls, 0.866 to 0.933 seconds apart, where
`NPC.GetSecondsPerAttack` said 0.866. That is as fast as this hero can attack. It gives real orders to your hero, so only call it while the
player wants to fight.

### It does what the player has set

UCZone's menu has a page for this under another name, "Hit & Run". The function writes those settings into your table, so an empty one
means "as the player likes it". We know that it reads the page because we moved a slider: with Keep Distance on 50 the table said 50.

| Setting | Line in the menu | In our games |
| --- | --- | --- |
| `enabled` | Enabled | `true` |
| `need_attack` | Attack Target | `true` |
| `move_style` | Move Style: 1 Don't Move, 2 To Enemy, 3 To Cursor | 2 |
| `cant_attack` | Cant Attack: 1 Don't Move, 2 Move to Target, 3 Move on Safe Distance, 4 Move to Cursor | 3 |
| `distance` | Keep Distance, in percent | 75, and 50 once |
| `distance_min_diff` | Minimal Distance to Move, behind the gear of Keep Distance | 25 |
| `kiting` | Kiting | `true` |
| `maximal_distance` | no line of its own | infinite |

We have seen `move_style` at 2 and `cant_attack` at 3. The other numbers follow from the order of the two lists in the menu, so take them as a
good guess. If you read the menu yourself, mind that the documented `Get()` of such a list counts from 0.

The function asks your table for a key before it writes one. So a value you put in yourself, such as `{ distance = 60 }`, is probably kept.
Nobody has tried it yet, and nobody has tried what happens for a player who has switched "Hit & Run" off.

### It keeps its distance

`distance` is a share of your reach, and your reach is `NPC.GetAttackRange(me) + NPC.GetHullRadius(me)`: 600 and 24 for Lion, so 624. With 75
percent he wants to stand 468 units away. This is what that looks like when the fight begins right next to the target:

| Attack | Seconds after the first | Distance |
| --- | --- | --- |
| 1 | 0 | 86 |
| 2 | 0.900 | 183 |
| 3 | 1.767 | 260 |
| 4 | 2.633 | 357 |
| 5 | 3.500 | 434 |
| 6 and all later ones | every 0.867 | 468 |

He steps back in every pause and does not lose one attack. That is kiting, done for you. From the other side he stops a little early: from 646
units he walked in to 472, and with 50 percent, which is 312, he stayed at 334. That is what `distance_min_diff` is for: for less than 25 units he
does not take a step.

A melee hero is not tested.

## All three together

This is the heart of a script that needs no hero script of UCZone:

```lua
local settings, target = {}, nil

function OnUpdate()
    local data = LIB_HEROES_DATA
    if not (data and data.my_hero and data.get_target and data.orb_walker) then return end     -- the framework can change
    if not my_key_is_down() then target = nil return end                                        -- let go of the key, let go of the target
    if target and not Entity.IsAlive(target) then target = nil end
    target = data.get_target(data.my_hero, nil, target, nil, true)
    if target then data.orb_walker(Heroes.GetLocal(), target, settings, true, 3) end
end
```

`my_key_is_down` is yours to write, with a key from your own menu. We have tested the three calls and not this very script, so begin in a demo game.

## Your own timing

If you write your own orb walker, some numbers of the documented API are easy to mix up:

| You want | Use | Do not use |
| --- | --- | --- |
| Time from the start of an attack to the launch | the first result of `LIB_DAMAGE_PREDICTION.calculate_attack_point(unit)` | `NPC.GetAttackAnimPoint(unit)` alone: it is the base value without attack speed, 0.430 for Lion where the real time was 0.222 |
| Time between two attacks | `NPC.GetSecondsPerAttack(unit, false)` or `NPC.GetAttackTime(unit)` | `NPC.GetAttacksPerSecond(unit)`: it gave 1.700, which is the base attack time |
| Time the animation goes on after the launch | measure it | `XHelpers.XNPC:GetAttackBackswingTime(unit)`: a list by name with 0.3 as the default. Lion's was 0.48 |
| Time to turn before the attack begins | `NPC.GetTimeToFacePosition(unit, Entity.GetAbsOrigin(target))` | `NPC.GetTimeToFace(unit, target)`: it said 0 every time |

## What UCZone's own scripts use

Two fields are useful to read. `LIB_HEROES_DATA.is_combo` was true while the combo key was held, and `LIB_HEROES_DATA.combo_target` held the target
of UCZone's own script in that moment. It keeps its target as the lock above does: once the mouse was nearer to the other enemy, and the
target stayed.

The scripts also have helpers of their own: `target_check`, `auto_orb_target_check`, `can_combo`, `auto_orb` and `check_combo_target`. They
survived 24 December. We called the first three, and they answer with a yes or not at all:

- `can_combo` seems to ask whether a hero can act. With the record of an enemy as the first argument it said yes in the 17 looks in which he could and
  nothing in the 3 in which he was stunned.
- `auto_orb_target_check` said yes every time, at 237 units and at 870. So it is not about the range.
- `target_check` said nothing, whatever we gave it.

They stand in [LIB_HEROES_DATA](../framework/LIB_HEROES_DATA.lua) as the class `LIB_HEROES_DATA.script_helpers`, the type of the third thing
that `LIB_HEROES_DATA.get()` gives back. I would build on the calls above and leave these alone.
