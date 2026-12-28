# Game data by name

`KV_LIB` and `XHelpers.xkv` read the game's own data files: every value of every spell, item, unit and hero, by name, also for things
that are not in the match. If you keep generated tables with such numbers in your script, you can throw most of them away.

```lua
local kv = KV_LIB:GetAbilitySpecialKeyValues("lion_impale")      -- the whole record of the spell, its values are in kv.AbilityValues
local text = KV_LIB:GetAbilitySpecialValue("lion_impale", "AbilityCooldown")   -- "14 13 12 11", a text with one number per level
```

## How good it is

UCZone keeps an export of the game's data files in its own folder, under `assets/data`. We held what the functions say against tables that a
generator of ours makes from that export, patch 7.42a:

| What | Values compared | Equal |
| --- | --- | --- |
| Spells and items, special values of 825 names | 7,828 | 7,823 |
| Items, heroes and units, 1,054 names | 17,383 | 17,256 |

Of the five spell values that differ, four are a fault of our generator, not of the framework, and the fifth is the subject of the next part.
The 127 others are all the list of talents, where the framework adds one entry that the files hold elsewhere.

That says the functions read well. Whether the export is right, only the game can say. In our games up to 28 December we read 45,353 values from
live spells and items, and 44,290 were what the export has. The other 1,063 readings are 535 different values, and for 531 of them the file itself
names what changes it: a talent, Scepter or Shard, a bonus to areas, a Dormant Curio, the level of the hero, or that the game works the number out
while it runs. Three more belong to a spell that stood [above its highest level](#a-spell-can-stand-above-its-highest-level). The last one we read
just as Undying learned the second level of Soul Rip: the level still said 1, and the values were those of level 2. So the copy is good.

The Dormant Curio took us a while. 64 neutral items have the mark `apply_curio_bonus` next to a value. Fourteen heroes who had owned a Dormant
Curio held such an item at level 2, and it gave 30 percent more than the file says, 52 bonus damage instead of 40 for Gunpowder Gauntlets, 9.1
percent more spell damage instead of 7 for a Partisan's Brand. At level 1 all 321 readings were as in the file.

The table was made before the [two new builds of the framework](when-the-framework-changes.md) came on 24 December. The values stayed: on 26
December 4,793 of the 4,796 values in the 430 spells the probe read by name were equal. What did change is the form, and the example further down
is ready for both.

## But it is a copy

The fifth value is the one to remember. The cooldown of Bex's Engorge was 13, 9 and 5 seconds in the framework and 30 in the game, and it still
was two weeks after the game had changed it. The live spell said 30, and our tables had it because we had put it right by hand. How soon the
copy catches up after a patch we do not know.

So the order is:

1. **A spell that is in the match:** `Ability.GetLevelSpecialValueFor(ability, key)`. It is live, and it knows talents, items and the level
   of the hero.
2. **A spell that is not in the match, or a number for planning:** `KV_LIB`. It gives the base value, without talents, without area
   bonuses and without the growth of the next part.
3. **A number you know to be wrong in the copy:** a small list of your own, with the date and the patch, so that you can delete it
   later.

`XHelpers.xkv:GetAbilitySpecials(name)` gives base values too, but it stops with an error inside the library when a spell has an entry without a
base value, for example one that only counts with a Shard. In the file these are 240 of the 1,661 spells with values, and none of the items. That
is worked out, not read: the probe counted 17 times how many names had answered, and each time it was the number of names without such an
entry. Take `KV_LIB`.

## Some values grow with the hero

Many innate spells get better with every level of the hero, while the spell itself stays at level 1. In the files the growth stands next to
the value. This is `bonus_magic_damage` of Bex's Madness:

```
"value"             "20"
"hero_levelup"      "8"
"levelup_interval"  "1"
```

The live spell adds it for you:

```lua
live = value + hero_levelup * (hero_level // levelup_interval)      -- without an interval in the file it is 1
```

So Madness has 28 at the first level and 140 at the fifteenth, and both numbers came up in our matches. The rule held for 304 of 308 readings
of 96 such values in the logs. The other four are a Slardar and a Night Stalker with a Scepter, which puts a bonus of its own on top
(`special_bonus_scepter`, next to the others in the file). (The probe writes the levels of the heroes down once a minute. In more than half of
the readings that settles the level, in the others the rule fits a level between the two notes.) In the files of patch 7.42a 130 values of 92
spells have this growth, cooldowns among them: Monkey King's Mischief goes from 24 seconds down to 12 at level 25.

**A function that reads by name gives you the 20.** For a hero in the match read the live spell. Without one, add the growth yourself. The record
of `KV_LIB` has the two extra fields:

```lua
local entry = KV_LIB:GetAbilitySpecialKeyValues("bex_madness").AbilityValues.bonus_magic_damage
if type(entry) ~= "table" then entry = { value = entry } end      -- a value with nothing next to it is plain text
local base, growth = tonumber(entry.value) or 0, tonumber(entry.hero_levelup) or 0
local every = tonumber(entry.levelup_interval) or 1
local value = base + growth * (hero_level // every)      -- hero_level is NPC.GetCurrentLevel(hero), or the level you plan for
```

The probe works out this sum too since 23 December. Up to 26 December it was the live value in 313 of 353 looks. The other 40 are Arc Warden's
Tempest Double before he had learned it: the live spell says 0 as long as it has no level. A few things to know about such an entry:

- It can be a plain text instead of a table. The `max_madness` of the same spell is just `"100"`. Since 24 December every entry comes that way
  that has nothing but a value: 543 of the 2,027 tables in the spells the probe compared had become text, and 26 of 212 in the items. So look at
  the type before you go in, as the second line of the example does. Without that line you get no error. A text has no field `value`, Lua gives
  you nil for it, and the sum is 0.
- For a value that does not grow, the text can hold one number per level of the spell, `"105 170 235 300"` for the damage of Impale. None of the
  130 that grow does.
- It need not have a `value` at all. `attack_speed_bonus` of Lifestealer's Ghoul Frenzy holds nothing but the growth, and that is what the `or 0`
  is for. For 107 of the values we read live the entry was like that, with the growth, a talent, Scepter or Shard, or the mark of the next point.
- With the mark `dynamic_value` the game works the number out while it runs, such as the strength from Axe's One Man Army. No table has it, only
  the live spell.

## A spell can stand above its highest level

In both matches with a Winter Wyvern she had Splinter Blast at level 5, and the file has four levels. We believe that this is her innate,
Eldwurm's Edda: she can use it up to raise the level of a basic ability by one, [the highest level
included](https://dotacoach.gg/en/heroes/winter-wyvern). The live spell simply went on, with half a step more: 360 damage after 80, 160, 240
and 320, and a slow of 37.5 percent after 27, 30, 33 and 36.

A table of your own has nothing at place five, and `nil` in the middle of a sum stops your script. Read the live spell, or fall back to the
last number you have:

```lua
local damage = values[level] or values[#values]
```

## The getters of XAbility

`XHelpers.XAbility:GetRadius(ability)` and its relatives save you the search for the right key. They know the usual names for a
radius, a width, a speed or a stun time. When they answer they are right, but for a few spells they have a number of their own. When a
spell keeps the value under another name they answer 0, and that happens often. **A number is good, a 0 proves nothing.**

```lua
local radius = XHelpers.XAbility:GetRadius(ability)
if radius == 0 then
    radius = Ability.GetLevelSpecialValueFor(ability, "my_spells_own_key")
end
```

[When a getter says 0](when-a-getter-says-0.md) lists the spells and items a getter said 0 for, each with the key to read instead. And look
at a number before you use it: `GetAOERadius` gave NaN, "not a number", for Ice Blast, and `GetSilenceDuration` for the traps of Templar
Assassin. Every comparison with that is false, so `radius > 0` and `radius <= 0` both say no. `radius == radius` is the test.

Two of them mislead by their name. `GetMaxCastRange` is 0 for every spell we saw but Primal Beast's Onslaught, where it is the length of his
charge. The cast range is `GetEffectiveCastRange`, and that is the plain number without the hero's bonus.

## The dodger's table

`DANGEROUSES_LIB` holds what UCZone's dodger knows: 303 dangerous spells with their projectile, modifier or particle, their cast point and
the answers that work against each. The cast point equals the game's data for all 290 spells that have both. As data for a script of your
own it is worth a look, and so are the small functions in it, such as the damage of a spell or the time at which it lands. We asked all
173, and none contradicts the game's values: [the rule of a single spell](damage.md#the-rule-of-a-single-spell). The rules the dodger
makes from it (`LIB_DODGES_TABLE`) are not in reach of a user script.
