# First calls

UCZone's loader puts the framework into memory once. After that nothing happens by itself: a function answers when your script calls
it. And there is a second step that is easy to miss. Some objects do not exist until somebody makes them.

So there are three kinds of parts:

1. **The library keeps them going.** `LIB_HEROES_DATA.my_hero`, the lists of heroes, the creep records, Roshan, the last seen
   positions of heroes in fog, line projectiles. Just read them, if they are there.
2. **They answer when you ask.** Nearly everything in `XNPC`, `XAbility`, `XItem`, `KV_LIB` and `GTD`. No setup.
3. **They exist after a first call.** Ability records, records of other heroes, a damage forecast, an area positioner, a hero script's
   own tables. This page is about these.

So when a function gives you nothing, look here first.

Check that a name is there before you use it. The framework changes, and a missing name is an error on every update. Nearly all helpers, the two
lists of heroes and the whole table `ZHelpers` are gone since 24 December: [when the framework changes](when-the-framework-changes.md) and
[without the helpers](without-the-helpers.md).

## Your own hero: nothing to do

```lua
local me = LIB_HEROES_DATA and LIB_HEROES_DATA.my_hero
if me then                               -- do not count on it in the first moments of a game
    local unit = me()                    -- calling the record gives the unit
    local range = me:attack_range()      -- the range with bonuses and the hull of your hero
end
```

`my_hero` is a hero record with some sixty methods, all of them in [__HeroData](../types/__HeroData.lua). The library refreshes it on every
update.

## Another hero: `init_hero`, and again before each read

```lua
local record = LIB_HEROES_DATA.init_hero(enemy)          -- enemy is a unit
print(record.hp, record.maxhp)
```

The record is a snapshot. In our test it still said 1900 health while the hero had 1476, and later 857. On another day it held a place the
hero had left 372 units ago. A second `init_hero(enemy)` put it right each time. So call it again right before you read, or ask the documented
API, which is simpler: `Entity.GetHealth(enemy)`.

`LIB_HEROES_DATA.enemies` and `teammates` are lists of units, not of records. They are empty for the first seconds of a game and fill
up as heroes are seen. For a script that has to run on any day take `Heroes.GetAll()` and `Entity.IsSameTeam(me, hero)`.

## A spell: `init_ability`

```lua
local spell = LIB_HEROES_DATA.init_ability(ability)      -- the spell itself, or its name
if spell:is_castable(NPC.GetMana(unit)) then
    local range = spell:range()
end
```

That worked every time, in all three demo games in which we tried it. Of the 23 methods we called, eleven are right and most of the rest had
nothing to disagree with, see [__AbilityData](../types/__AbilityData.lua). All of it is from spells. By the definitions an item gets such a
record too, but our Lion never carried one when we asked. `cast_notarget`, `cast_position`, `cast_target` and `toggle` act, so we left them
alone.

## A damage forecast: `predict`

```lua
local unit = Heroes.GetLocal()
local forecast = LIB_DAMAGE_PREDICTION:predict(unit, {
    hp = Entity.GetHealth(unit), max_hp = Entity.GetMaxHealth(unit),
    projectiles = true, ability_projectiles = true, ability_animations = true, modifiers = true,
    aura_event_dots = true, reflect_damage = true, self_attack_cost = true,
})
for _, hit in ipairs(forecast.attacks) do
    -- hit.delta (seconds until it lands), hit.damage, hit.max_damage
end
```

Give it `hp` and `max_hp` every time: without `hp` it raises an error as soon as somebody attacks the unit. With these two alone it holds plain attacks and
nothing else, the seven switches add the rest. For a unit you get the same object back on every call, filled again. How good it is, what it misses and who
stands behind a hit: [damage](damage.md#what-is-coming-at-a-unit).

## An area spell: `AoEPositioner`

```lua
local area = AoEPositioner:new(spell_name, nil, nil, nil, nil, nil, nil, nil, nil, nil, NPC.GetUnitName(unit))
if area then
    area:update_internal_data()          -- without this its first answer is empty
    local where, count, heroes = area:get_best_position_for(enemy)
end
```

This is the weakest page of the framework. The odd call with nine times `nil` is the only one of four that gave us an object: the name of a
spell, and as the eleventh argument the name of the hero. And it did so for one spell only, a seasonal one
(`seasonal_dark_carnival_firework`). The same form for Lion's Hex stopped inside the library, and so did the name alone, because there was no
menu section. The object then found a good point in each of four tries, 153 to 266 units from the enemy for a radius of 600. Treat it as a
lead.

Leave out `init()`, which builds menu controls, and `auto_usage()`, which casts. Two methods that also looked for a point,
`find_best_position_for_target` and `find_optimal_center`, are not there since 24 December.

## The order queue of a unit

```lua
local queue = XHelpers.XOrderQueue
local id = queue:RegisterNPC(enemy)      -- a text, keep it
local orders = queue:GetQueue(enemy)
queue:UnregisterNPC(enemy, id)
```

Your own hero is registered already. The orders of the framework's own target selector and orb walker do not show up in the queue. What a script
hands to `queue:HandleOrder(order)` does.

## Everything a hero script gets: `LIB_HEROES_DATA.get`

This is the call UCZone's own hero scripts begin with. Without arguments it gave all eleven results:

```lua
local hero_lib, my_data, helpers, array_helpers, variables, linkbreaker, items_system, units_system,
      combo_inactive, combo_active, ability_system = LIB_HEROES_DATA.get()
```

| Result | What came back |
| --- | --- |
| `hero_lib` | the record of your own hero, the same object as `my_hero` |
| `my_data` | a table of 16 fields: health, mana, position, spells, talents. It has no `ref` |
| `helpers` | a helper table made for your script. 138 entries on 22 December, 13 on the 27th: `get_combo_units`, `override_my_data` and 11 names the shared `LIB_HEROES_DATA.helpers` never had |
| `array_helpers` | three small array functions |
| `variables` | timers: `set_timer`, `check_timer`, `set_tick_timer` and `caches` |
| `linkbreaker` | `can_break`, `do_break`, `is_ready` and more, by the names about Linken's Sphere and Mirror Shield |
| `items_system` | `do_items`, `is_ready`, `is_item_enabled`, `get_list` and more |
| `units_system` | `ability_is_ready`, `cast_funcs`, `do_units_combo` |
| `combo_inactive`, `combo_active` | two functions |
| `ability_system` | a table with `is_ready` |

So this call survived 24 December, and the helpers did not survive in it. `LIB_HEROES_DATA.get_helpers()` does not bring them back either: it takes
nothing, as the definitions say, and gives a table with the first two of those 13 names. If you came for them, take the documented calls:
[without the helpers](without-the-helpers.md).

We only know the names inside results 5 to 11. What they take and do is written nowhere, and we did not call them.

A script that only wants to read does not need this call at all.

## The long name of a hero

Where the framework wants the name of a hero, it wants the long one, `npc_dota_hero_bex`, as `NPC.GetUnitName(unit)` gives it. The short one is no
error, and that is the trap. You get an answer, only not the one you wanted:

| Call, while Bex was played | With `npc_dota_hero_bex` | With `bex` |
| --- | --- | --- |
| `LIB_HEROES_DATA.script_is_relevant(name)` | yes | no |
| `LIB_HEROES_DATA.script_hero_data(name)` | a table with 22 entries | one with 16, and without the unit |
| `LIB_HEROES_DATA.get_controlled_hero(name)` | the hero | nil |
