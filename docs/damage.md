# Damage

The framework has three calculators, and they answer three different questions.

| Question | Function | How good it was |
| --- | --- | --- |
| What does this spell of mine do to him? | `GTD.get_true_damage` | within 1 point on 1,785 of the 2,174 hits that could tell |
| What is left of this much damage after resistance? | `predict_magic_damage`, `predict_physic_damage`: among the helpers until 23 December, in `GTD` since then | exactly your number times the documented multiplier, 1,152 of 1,152 |
| What is about to hit this unit, and when? | `LIB_DAMAGE_PREDICTION:predict` | asked with its seven switches it had three of four hits before they landed. The time is good, the size an estimate |

## Your own spells

```lua
local me = LIB_HEROES_DATA.my_hero
local damage = GTD.get_true_damage(me, enemy, "lion_impale", ability)
```

This is the best find of the whole study. It gives the final number, after resistance. The match probe writes every hit of your own spells
and items on an enemy hero next to it, and this is what came of it so far. What the number stands for is not the same for every spell, so
that has a column of its own:

| Spell or item | The number is | Hits that could tell | Met within 1 point |
| --- | --- | --- | --- |
| Impale (Lion) | the hit | 22 | 22 |
| Finger of Death (Lion) | the hit | 4 | 4 |
| Spark Wraith (Arc Warden) | the hit | 456 | 419 |
| Flux (Arc Warden) | one tick, half a second | 1,060 | 800 |
| Scream of Pain (Queen of Pain) | the hit | 52 | 44 |
| Shadow Strike (Queen of Pain) | the first hit, without the ticks | 23 | 21 |
| Shrapnel (Sniper) | one tick, a whole second | 98 | 97 |
| Concussive Grenade (Sniper) | the hit | 2 | 2 |
| Stroke of Fate (Grimstroke) | the hit on the first unit in the line | 41 | 25 |
| Ink Swell (Grimstroke) | one tick, a fifth of a second | 137 | 91 |
| Overwhelming Odds (Legion Commander) | the hit, with everybody who stands in the circle at that moment | 23 | 15 |
| Ice Blast (Ancient Apparition) | the explosion, without the ticks | 6 | 6 |
| Soul Rip (Undying) | the hit, by the units that stand around at that moment | 8 | 7 |
| Primal Roar (Beastmaster) | the hit | 19 | 16 |
| Viper Strike (Viper) | one tick, a whole second | 63 | 60 |
| Corrosive Skin (Viper) | one tick, a whole second | 142 | 138 |
| Crippling Crossbow | the hit | 18 | 18 |
| Mjollnir, Maelstrom, Bloodthorn, Vile Phial, Gunpowder Gauntlets, Orchid | nothing, it is 0 | 974 | none |
| Cold Feet and Ice Vortex (Ancient Apparition) | nothing, it is 0 | 236 | none |
| Blade Mail and Chipped Vest, the damage they give back | nothing, it is 0 | 112 | none |
| Moment of Courage (Legion Commander), the attack it adds | nothing, it is 0 | 10 | none |
| Blink (Queen of Pain), the hit where she lands | nothing, it is 0 | 10 | none |

For thirteen more the number is not what arrives as one hit, so they have no line in that table:

| Spell or item | The number is | What the game did |
| --- | --- | --- |
| Sonic Wave (Queen of Pain) | the whole wave | It deals it in 14 parts over 1.3 seconds. Six waves hit a hero with all their parts, and each time the sum was within 3.4 percent of the number |
| Phantom's Embrace (Grimstroke) | one second of it | It deals ticks of half a second, and all 113 of them were half the number, within 1 point |
| Assassinate (Sniper) | the spell and one plain attack together | It deals them as two hits. In 15 shots the two together were 1.00 to 1.59 times the number and never less, so take it as the least that will come |
| Chilling Touch (Ancient Apparition) | the spell and the attack that carries it | The game reports the spell's part alone. In all 39 hits that got through the number was 29 to 68 points more, which fits one attack after armor |
| Decay (Undying) | the hit and 80 points more | The 80 are the health that goes with the 4 points of strength it steals, [20 for each](https://liquipedia.net/dota2/Version_7.42). The game reports the hit alone, and without the 80 the number fits 48 of the 53. For a kill check it is the better number: a Sniper went from 905 health to 711 with a Decay that dealt 117 |
| Wild Axes (Beastmaster) | the hit, one stack too few | Every axe leaves a stack on its target that makes the damage after it 4 to 7 percent bigger, and it [has its own in it already](https://dota2.fandom.com/wiki/Beastmaster). With that one on top the number fits 74 of 101 hits, and with two of them the 14 in which both axes landed at once. Eight of the other 13 ran into Infused Raindrops or a Safety Bubble |
| Poison Attack (Viper) | one tick of a single stack | [Up to six stacks](https://dotacoach.gg/en/heroes/viper) tick as one hit, once a second. With as many whole stacks as fit the number is right for 120 of 132 ticks, and 45 of them were one stack |
| Nethertoxin (Viper) | one second of it at its weakest (`min_damage`) | It ticks every half second and [grows for 4 seconds](https://dotacoach.gg/en/heroes/viper). The ticks began at half the number and ended at 1.4 times: 16 at first and 44 at the end, where it said 31.6 |
| Predator (Viper) | the damage for one percent of missing health | He does that [for every percent](https://www.dota2protips.com/heroes/viper) the target has lost. The number was 0.24 to 0.69, the hits did 3 to 51 |
| Hydra's Breath | 25, the attack damage the item adds | The poison did 18 to 121 a hit, and the number does not know it |
| Blood Grenade | the hit where it lands | It bleeds on, 15 a second for 5 seconds, and that is not in it |
| Conjurer's Catalyst | 80, the damage before resistance | An enemy who has taken 150 spell damage overheats and hurts his friends around him, with 80 when he is a hero and with [20 when he is not](https://dotacoach.gg/en/items/conjurers-catalyst). The number is 80 for both. The eight hits we have did 12 to 77. With the resistance, the caster's extra spell damage and the stacks of Wild Axes five of them fit 80, and the three on a Terrorblade among his illusions fit 20. The log does not count the stacks, so we took as many as fit |
| Dust of Appearance | 25, the damage before resistance | The two hits we have did 17 to an Invoker who let through 59 percent of a spell and 16 to a Slark who let through 66, so do not take the number for the hit |

The documented `Ability.GetDamage` says 0 for all of them but Finger of Death and Ice Blast, and for Finger of Death it leaves out the extra
damage the spell collects per kill. The calculator has it. It also followed the 15 percent more spell damage that the hero had for a while in one
match, the 6 percent of a Kaya in another, the 10 percent of a Kaya and Sange and of the enchantment Timeless, and targets that let through
anything from 20 to 85 percent of a spell.

What to know before you build a kill check on it:

- **What it counts depends on the spell.** Nothing in the answer tells you which, but a table next to the function gives a hint.
  `GTD.custom_damage` holds 155 functions by the name of a spell or item (the list is at the end of [GTD](../framework/GTD.lua)), and as we
  read it these are the ones with a rule of their own. Decay, Soul Rip, Overwhelming Odds, Flux, Ice Blast, Chilling Touch, Assassinate and
  Finger of Death are in it, every one with a line of its own on this page. Impale, Spark Wraith, Primal Roar and Wild Axes are not. So
  `GTD.custom_damage["your_spell"] ~= nil` means: look twice. When yours is not in the tables above, hit somebody with it once and compare.
- **What comes on top later is not in it.** Stroke of Fate gets stronger with every unit it goes through, by 20 to 80 points for a hero and
  half of that for a creep. The number stays the one for the first unit. With Aghanim's Shard Ink Swell hurts 40 percent more, and the number
  stays the one without it: 46 ticks were 1.4 times the number, within 1 point. The blow at the end of Ink Swell and of Phantom's Embrace,
  17 to 413 points in the ten cases we saw, is not in the number either.
- **0 means "I have no number" or "a shield takes all of it", not "no damage".** The items in the table did hurt, and the answer was 0 each time.
  Treat a 0 as "ask something else", for example the spell's own value times `NPC.GetMagicalArmorDamageMultiplier(enemy)`, and look for a shield.
  With Flux a 0 has two more meanings. The spell does nothing while a friend of the target stands within
  [225](https://liquipedia.net/dota2/Arc_Warden) units of it. The calculator seems to know that rule, but it sees a friend where the game sees
  none: 187 ticks landed although the number said 0, about every fifth one that landed. Whom it takes for one is not settled. Since 24 December
  the probe counts who stands within 600 units of the target. Of 142 such ticks 139 had a creep there or a unit that is neither hero nor creep, a
  ward, a tower or something summoned (the probe does not write down which), and the other three a second hero. With nobody but the target there
  the number was never 0 for a tick that landed. But 248 other ticks had a creep or such a unit near and a good number, so that is a hint and no
  rule. When it says 0 for Flux and there is no shield, count the friends within 225 units yourself. The other meaning has a point of its own,
  the next one.
- **Infused Raindrops make small hits look like nothing.** The drops take 120 points off a spell's hit, but only from a hit of 75 points or more, and
  the item says so itself (`min_damage`). The calculators take the 120 off every hit. Nine ticks of Flux did 22 to 25 to a Razor with drops, and both
  `GTD.get_true_damage` and `mitigate_damage` said 0 for them. So when the target has the drops and your hit is a small one, reckon without them:

  ```lua
  local drops = NPC.HasModifier(enemy, "modifier_item_infused_raindrop")      -- they count from 75 points of raw damage up
  ```

- **It can be infinite, and it can be below 0.** Ice Blast kills a hero who falls under a share of his health. The three times it did, the number
  was `inf`. Below 0 it was for Pudge, whose Flesh Heap takes a fixed part off every hit: -14 when a shield had already taken everything, and
  -1.8 to -9.4 for 22 ticks of Flux that were smaller than the block. None of these did any damage. Both are fine in a comparison and a surprise
  in a sum.
- **Lion's fists carry the name of his spell.** For 20 seconds after Finger of Death he fights with his fists, and a quarter of every blow
  (`cleave_damage`) also goes to those behind his target. The game reports that part as Finger of Death. 61 of them in one demo game did 33 to 96
  points, where the number for the spell said 591 to 876. They are not in the table. If you listen to `OnEntityHurt`, tell the two apart by the size.
- **Shields are in it, so do not take them off twice.** An Ice Blast on a Pudge with a shield of 149 points did 117 instead of 266, and the
  number said 117. It said 0 for all 15 hits that the 1,800 points of a Bex in Howling Mass swallowed on 23 December, and for 35 of 37 such
  hits since. The other two landed while she was in the fog, where it can not see her shield. In every hit that a shield changed, more than
  a dozen with the shield written next to them, the number had it off. The block of Pudge's Flesh Heap is in it too, and so are the 120
  points of Infused Raindrops, as long as you ask before the hit: 127 at the beginning of the cast, 128 landed, and right after the hit,
  with the drops used up, the number was 213. Abaddon's Borrowed Time is not in it: two Spark Wraiths did nothing to him, where the number
  said 184 and 181. Look for `modifier_abaddon_borrowed_time`. Templar Assassin's Refraction is not in it either. Three Spark Wraiths flew
  into that one, the game took nothing from her, and the numbers were 211, 187 and 175. Look for it yourself with `NPC.HasModifier(enemy,
  "modifier_templar_assassin_refraction_absorb")`. For the hit that breaks a shield the number can be off as well: 26 where 3 landed on that
  Bex.
- **What makes a target take more is in it as well.** A hero under Bounty Hunter's Track took [6 percent
  more](https://dota2protracker.com/patches/7.42), or 10 at the next level, and the number had it each time. Grimstroke has a talent with which
  the two heroes in his Soulbind take [25 percent more spell damage](https://liquipedia.net/dota2/Grimstroke/Changelogs). In one match a Slark
  hung on a Pudge like that. A Spark Wraith did 224 to him. The number said 223.7, and the documented multiplier alone makes 179. Once the Slark
  was dead, the ticks of Flux on the Pudge were back from 19 to 16. The stacks that Beastmaster's Wild Axes leave on a target are in the number
  of his other spells too. One thing may be missing: two Decays on a Life Stealer did 20 and 25 percent more than the number has for the hit.
  That is what Undying's own Flesh Golem [adds at its first two levels](https://dota2protracker.com/patches/7.42), but the probe did not write
  down what was on him.
- **It goes by what you can see.** Queen of Pain's Veil of Discord makes a target take 8 percent more. When a poisoned hero walked into the
  fog, the number lost those 8 percent, and the ticks of the game did not.
- **It is asked for this moment.** Overwhelming Odds shows it best. Its number is the damage of the spell, the same again for every enemy
  hero in the circle and 14 to 20 for every other unit, as they stand there when you ask. The probe asks right after the hit, and by then
  those the cast has killed are gone. In 8 of the 23 hits the number was short by their share, which was 16 for one creep, 100 for a hero
  and 80 for four creeps before resistance. Undying's Soul Rip counts whoever is near as well: 161 at the beginning of one cast, 179 at the
  hit, and 180 landed. So ask right before you cast. (That the small shares were creeps is a guess, the probe did not write down who stood
  there.) For Bristleback the moment matters as well. The number knows his passive and the side you hit him from: during one Phantom's
  Embrace it went from 105 down to 63 before resistance, and the ticks from 37 to 22 with it. So when he turns his back while your spell is
  on its way, he takes less than the number said.
- **What happens until the hit is not in it.** Since 24 December the probe also asks at the moment a cast begins, which is when your script has to
  decide. For a spell that takes its time that number is the weaker one. A Spark Wraith needs two to three seconds to arrive: of 108 in the games
  of that day the number from the beginning of the cast was right for 76, and the one from right after the hit for 92. In between the block of
  Pudge's Flesh Heap came up (250 at the beginning, 224 at the hit) or ran out, another hit used up his Infused Raindrops, the barrier of a Pipe
  of Insight went up or broke (156 and then nothing, or 23 and then 159), a shield rune ran out (150 and then 164), Skywrath Mage put up his
  shield (182 and then nothing), or Necrophos went into his Ghost Shroud, where he takes a fifth more (211 and then 254). In the five matches of
  27 December it was 136 against 160 of 171, and on 28 December 22 against 29 of 31. Of the 350 ticks of Flux of 24 December it was 148 against
  200, and there it mostly was the 0 again: 130 ticks landed after a 0 from the beginning of the cast, and for 97 of them a unit that is neither
  hero nor creep had stood near the target at that moment. A spell that goes on for a while changes with the target too: every stack of Viper's
  Poison Attack [takes 4 to 10 percent](https://dotacoach.gg/en/heroes/viper) off the resistance, and the ticks of one Viper Strike went 50, 54,
  57, 65. The number followed, but the one from the start of the cast was right for 22 of 63. So leave some room when the spell is slow, and ask
  again as late as you can. A spell that lands at once does not have this problem: for the 19 heroes that Beastmaster's Primal Roar hit on 26
  December both numbers were the same.
- **Your own Partisan's Brand is not in it.** With this neutral item your spells do
  [7 percent more](https://www.dota2protips.com/items/partisans_brand) to everything a player controls, and 9.1 percent more when it was made
  from a [Dormant Curio](game-data.md). In one of our matches Arc Warden carried it for the last thirteen minutes. In that time 47 hits of Flux and
  Spark Wraith were the number times 1.091, within 1 point, and none was the number alone. The brand counts before a barrier takes its part: a
  Spark Wraith that broke the barrier of a Pipe of Insight did 110 where the number said 95. The other numbers of the framework do not have it
  either, `mitigate_damage` and `my_hero:amplify()` included. Read it off the item and put it on top:

  ```lua
  local brand = NPC.GetItem(Heroes.GetLocal(), "item_partisans_brand")      -- nil without one, and while it lies in the backpack
  local factor = brand and 1 + Ability.GetLevelSpecialValueFor(brand, "bonus_damage_pct") / 100 or 1
  ```

- **A Prophet's Pendulum on the target is not in it.** This neutral item [puts 30 percent of the damage
  off](https://nerdburglars.net/question/does-prophets-pendulum-make-shadow-shaman-die-after-the-chicken-transformation/) and deals it over
  the next 8 seconds. Three Primal Roars hit a hero who had one: 112 landed where the number said 159, 155 for 221 and 161 for 229, 70 percent
  each time. Nine Spark Wraiths on an Axe, a Witch Doctor and a Bex who had one did the same, 136 for 193 for example. `mitigate_damage` does
  not know it either. So look for it on the target:

  ```lua
  local mark = NPC.GetModifier(enemy, "modifier_item_prophets_pendulum")
  local at_once = mark and 1 - Ability.GetLevelSpecialValueFor(Modifier.GetAbility(mark), "delay_pct") / 100 or 1      -- 0.7 with one
  ```

- **An Aeon Disk is not in it.** For 2.5 seconds after it went off [all damage to its owner is
  zero](https://dotacoach.gg/en/items/aeon-disk). Two ticks of a Viper Strike did nothing to an Enchantress under hers, where the number said 82 and
  100 and `mitigate_damage` no less than the plain multiplier. The tick before them, the one that set the disk off as we read it, did 62 of 100. While
  it runs she has a modifier you can ask for:

  ```lua
  local nothing_lands = NPC.HasModifier(enemy, "modifier_item_aeon_disk_buff")
  ```

That is where 374 of the 389 misses come from: 187 ticks of Flux with a 0, 48 hits with a Partisan's Brand, 46 ticks of Ink Swell with the Shard,
25 ticks of Flux that Pudge's Flesh Heap took whole, 12 Strokes of Fate that had gone through somebody before, 8 hits of Overwhelming Odds that
had killed somebody, 14 blocks, shields and Infused Raindrops, 15 hits on targets in the fog, 12 on targets with a Prophet's Pendulum, 3 around
an Aeon Disk, 2 on Abaddon in his Borrowed Time, the back of one Bristleback, and one Legion Commander who turned immune to debuffs in the moment
a Soul Rip came (166 where the number said 413). Two of the shields are the same case, a Tidehunter with a Safety Bubble of 125 points: neither
the game nor the number took it off, and the hits still were 7 percent below the number. Seven of the fifteen in the fog are one Shadow Demon:
the client had 67 percent for what he lets through, and the ticks did what 56 would. Two of the others are more than a Veil of Discord explains,
165 where it said 302 and 112 for 203. Two ticks of Flux did 8 for 19 to a Riki who was out of the game at that moment. The other fifteen: two
hits on Luna were 2 and 3 percent above the number, one on Bex was 3 percent below it and one of 36 on her got a 0, one tick of Shrapnel was 6
percent above it, three Strokes of Fate were 1, 12 and 15 percent below it, one tick of Flux did 7 to a Necrophos where the number said 5, one
did 4 instead of 20 to a Hoodwink who had next to no health left, one did 22 instead of 24 in the moment our own 15 percent more ended, one Spark
Wraith on a Riki was 2 percent below the number, two ticks of Corrosive Skin were 10 and 22 percent above it, and one tick of Flux did nothing to
an Outworld Destroyer where the number said 5.

### The ticks

For a spell that goes on hurting there is a second number. It is all ticks together, as raw damage: 100, 200, 300 and 400 for Shadow Strike at
the levels 1 to 4, which is four ticks of 25, 50, 75 and 100, and 600 once they came every 2 seconds instead of 3. It knows nothing of the
target and nothing of your spell damage, so multiply it by both:

```lua
local first = GTD.get_true_damage(me, enemy, "queenofpain_shadow_strike", ability)
local ticks = GTD.compute_dot_total(me, "queenofpain_shadow_strike", enemy, ability, 0)     -- the 0 is `instant_damage`

ticks = ticks * me:amplify() * NPC.GetMagicalArmorDamageMultiplier(enemy)
```

`me` is the record of your own hero. The sum is checked: 32 ticks of Shadow Strike could tell, and every one of them was the raw tick times
these two, within one point. A target under Veil of Discord took 8 percent more, which you have to add yourself.

It does not know every spell with ticks. For Shrapnel, Ink Swell, Phantom's Embrace, Flux, Cold Feet, Ice Vortex and Ice Blast the answer was 0,
and for the bleeding of a Blood Grenade it was 75, 15 a second for 5 seconds. Then go the other way and count the ticks yourself.
`GTD.list_max_dot_duration` says for how long the spell goes on, and it knew more of them: 13 seconds for Shadow Strike, 10 for Shrapnel, 6 for
Flux and 5 for Phantom's Embrace. For Ink Swell it said 2.5, where the ticks go on for 3 seconds, and for the three spells of Ancient Apparition
and for Blood Grenade it said 0. Both functions answer 0 for a spell without ticks too, so a 0 does not tell you which of the two it is.

### A number of your own

`GTD.predict_damage` takes a damage you hand in, looks up what kind of damage the spell deals, and gives what is left of it on that target:

```lua
local name = "legion_commander_overwhelming_odds"
local left = GTD.predict_damage(me, enemy, ability, 100, name, { name }, { [name] = ability })
```

Up to the demo games of 27 December 100 points came out as 100 times the magic multiplier of the target, times your own spell amplification, in
493 of 581 looks, with the spells of six heroes. Of the others 57 were lower, and that is right: a Pudge whose Flesh Heap blocked 8 to 26
points, and targets under a shield. 31 were higher, and that is right too: 20 with stacks of Wild Axes on the target, 10 under Bounty Hunter's
Track, and one, 73.5 for 70, under the aura of a Black Drake. In the games since it was 516 of 565, and every other number that was written out
was lower, as a shield or a block makes it. The last two arguments belong to the call. We had left them out for three matches, and every call
for a spell with a damage type ended in an error. A spell or item without a damage type, such as Blink, gives your number back as it was.

### A whole combo

`GTD.get_true_damage_from_list` returns the sum and a breakdown by name:

```lua
local list = { "lion_impale", "lion_finger_of_death" }
local abilities = { lion_impale = impale, lion_finger_of_death = finger }   -- name to ability, or to its record
local total, parts = GTD.get_true_damage_from_list(me, enemy, list, abilities, false, false)
```

`list` has to be a list. A table with the names as keys gives 0.

### What this rests on

Ten heroes, twenty-one matches and seven demo games. When a hit kills, the game reports only the health that was left, so such a hit counts
here only if the number was lower than that.

### How long does a combo take?

`GTD.single_cast_time` and `GTD.total_cast_time` sound like the answer, and they are not. It took us three demo games to see what they count, and
this is our reading of the numbers:

- The first one is the time to turn and the flight of the spell. For Impale on a target 616 units away it said 0.22 seconds, which is the way at
  2,800 units a second. For a spell that does not fly it said 0 to 0.1, the turn alone. The cast point is in none of them.
- The second one should be the sum over a whole list. For seven spells whose cast points add up to 1.10 seconds it said 0.35 to 0.72. In all 16 looks
  we have that was the number of Impale and 0.39 or 0.40 on top, as if one cast point of 0.30 and an input delay of 0.10 were all there is.

So add it up yourself, it is not hard: the turn once (`NPC.GetTimeToFacePosition`), `Ability.GetCastPoint` for every spell in the list, and for
the one that flies the distance divided by its speed.

## Raw damage after resistance

```lua
local magic = 300 * NPC.GetMagicalArmorDamageMultiplier(enemy)
```

`helpers.predict_magic_damage(enemy, unit, 300)` was the same number in every look. It multiplies, and it does not know what a spell does,
so the 300 has to be right. Since 24 December the function is not among the helpers any more but in `GTD`, and we have not called it there.
The line above needs neither of the two.

`LIB_DAMAGE_PREDICTION:mitigate_damage` goes further. It counts your own spell amplification and what takes a part off on the target. Of 100 points
it left 52 to 92 on Bristleback, 20 on an Ursa in his Enrage, 74 to 92 on a Pudge with his Flesh Heap on, 75 on a hero with an [invisibility
rune](https://dota2.fandom.com/wiki/Invisibility_Rune), 82 on a hero with Kunkka's rum, 82 to 91 on a Spectre with her Dispersion, 80 on a Bounty
Hunter in his Shadow Walk, 51 of pure, 19 of magical and 39 of physical damage on an enemy Bex in Howling Mass, and nothing under a shield rune.
Other shields come off as well. With 68 points of Aphotic Shield left on Abaddon, 100 points came out as 32 pure, 12.6 magical and 20.8 physical,
because the shield goes off after the resistance for a spell and before the armor for an attack. The barrier of a Pipe of Insight comes off, the
one of Crystal Nova, and Infused Raindrops do too. A block on top of a shield can take it below 0 here as well, once to -26. Of physical damage it
leaves nothing under an Ash Legion Shield, in Winter Wyvern's Cold Embrace, in Ringmaster's box and on a hero in his fountain.

It can say more than 100 too. A target under Bounty Hunter's Track takes 6 to 10 percent more of every kind of damage. Every stack of Wild
Axes adds its 4 to 8.5 percent to magical and pure damage, and nothing to physical damage. [The
wiki](https://dota2.fandom.com/wiki/Beastmaster) says that the stacks count for all damage of Beastmaster and his units, so for his attacks
the answer is probably too low. We did not test that. The library keeps a list of such modifiers,
`LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers`, and those of Wild Axes and of Undying's Flesh Golem stand in it.

The documented multiplier knows none of these. In three matches of 23 December the probe wrote out 75 looks in which the two did not agree,
and 74 of them have such a reason. In the two of 26 December it wrote out 84, and all of them have one. (For Kunkka's rum we only have the
function's word. None of our hits landed on a hero who had it.)

And the game takes its side. Since version 1.6 the probe asks right after every hit of our own spells what 100 points would become. In the
matches of 24 December the function and the documented multiplier said different things for 88 hits of Flux and Spark Wraith: 29 with the
block of Flesh Heap, 32 under a barrier, 13 on the two in the Soulbind, 13 with nothing but 15 percent more spell damage of our own, and one
under the aura of a Black Drake. Reckoned from the damage of the spell, 84 did what the function says, and none did what the multiplier
alone says. Two of the others used up Infused Raindrops, which were gone when the probe asked. The last two broke a barrier: asked with 100
points the function says 0, but 160 and 176 points flew in, and 110 and 57 of them landed. So hand it the damage of your own hit and not
100. A block takes the same points off a small hit and a big one too: 8 off a Spark Wraith of 222, and with the same 8 nothing is left of a
tick of 5. On 26 December there were 21 such hits of Decay, Soul Rip and Primal Roar, and it came out the same way: 18 did what the function
says and none what the multiplier alone says. Two of the other three hit a hero with a Prophet's Pendulum, which neither of the two knows.
The last one, a Decay on a Winter Wyvern, did half of what it should have, and we have no reason for it. (Wild Axes are not in this count.
`mitigate_damage` is one stack short for them, as the number of `GTD.get_true_damage` is.) In the five matches of 27 December there were 76
such hits. 58 did what the function says, and 12 of these landed on a Spectre, whose Dispersion takes 12 to 18 percent off. Five more ran
into a barrier or a block that 100 points misjudge, and `GTD.get_true_damage`, which knows the size of the hit, was right for all five. Nine
are the small ticks on a Razor with Infused Raindrops, two hit a target with a Prophet's Pendulum, one fell in the moment our own 15 percent
more ended, and one hit a Shadow Demon with a barrier of 51 points that the game did not count. The match with Arc Warden on 28 December had
51, and 48 did what the function says: a shield or a Bex in Howling Mass took all of 38, and ten landed on a target in a Soulbind. Two broke
a barrier, and one hit a target with a Prophet's Pendulum. So of 236 such hits in twelve matches 208 did what the function says, and nine
what the multiplier alone says, which are the small ticks on the Razor.

## What is coming at a unit

```lua
local forecast = LIB_DAMAGE_PREDICTION:predict(unit, {
    hp = Entity.GetHealth(unit), max_hp = Entity.GetMaxHealth(unit),
    projectiles = true, ability_projectiles = true, ability_animations = true, modifiers = true,
    aura_event_dots = true, reflect_damage = true, self_attack_cost = true,
})
for _, hit in ipairs(forecast.attacks) do
    if hit.type ~= LIB_DAMAGE_PREDICTION.attack_types.heal then
        Log.Write(string.format("in %.2f seconds: %d to %d", hit.delta, hit.damage, hit.max_damage))
    end
end
```

This is the second best find of the study, and for a script that saves its hero the best one. `forecast.attacks` is the list of everything the
library expects to hit this unit: when (`time_to_damage`, a time, and `delta`, the seconds until then) and how hard (`damage` at least and
`max_damage` at most, after armor and resistance).

With `hp` and `max_hp` alone you get plain attacks and nothing else. The seven switches add the rest, and no text we know mentions them. We found
them by handing the function a table that writes down what is looked up in it.

| Switch | What it adds |
| --- | --- |
| `projectiles` | attacks that are in the air |
| `ability_projectiles` | spells that are in the air |
| `ability_animations` | spells that somebody has begun to cast |
| `modifiers` | effects on the unit that tick |
| `aura_event_dots` | auras, and what about forty single spells do step by step |
| `reflect_damage` | what comes back from a reflected hit |
| `self_attack_cost` | what an attack costs the attacker himself |

### How good is it?

On 28 December 112 heroes fought in front of our Lion, eight at a time, and the probe asked for the forecast twice a second. Then we held each row
against what the game reported. "Came" means: from the same hero, by the same spell, and within a quarter of a second of the time in the row.

| The row says | Came | Known before the hit, middle value | Size within 5 percent |
| --- | --- | --- | --- |
| an effect ticks | 413 of 445 | 2.1 seconds | 244 of 412 |
| an attack after the next one | 36 of 43 | 1.3 to 1.5 seconds | 14 of 36 |
| an attack that is being swung | 35 of 41 | 0.1 to 0.2 seconds | 12 of 35 |
| an attack in the air | 30 of 42 | 0.1 seconds | 13 of 30 |
| a spell that is being cast | 15 of 26 | 0.3 seconds | 11 of 14 |
| a spell in the air, or an attack on several units | 3 of 4 | | 3 of 3 |

And the other way round: 691 real hits came while we asked. The last answer before the hit, half a second old at most, had 524 of them, and that
is 25,472 of 43,246 points of damage. (The second test, further down, had 1,127 of 1,507 hits with questions four times a second.) Of the 167 it
did not have, 29 stood in an answer after that one, so asking more often finds more. 36 stood in a row for another time. The two big ones: Black
Hole is one hit of 720 at the moment of the cast, where the game deals 429 four times, a second apart, and Huskar's Life Break came 0.36 seconds
before its time. The last 102 stood in no answer at all:

- attacks of your own team under Winter's Curse, Exorcism, Multishot, Counter Helix, Sleight of Fist, and from the second test Great Cleave
  (21 hits with 7,806 points), Geminate Attack, Arcane Orb and the blow of Enchant Totem
- Echo Slam's waves, Aftershock, Converge, Static Field, Doom, Penitence, Mutually Assured Destruction, Electromagnetic Repulsion, Unrefined
  Fireblast, Ice Shards, Shield Crash, Blink Strike and Backstab, Raven's Veil, Reactive Tazer, Time Lock, Onslaught and the first steps of
  Trample, and from the second test Double Trouble, Powershot, Whirling Death, Lunar Orbit, Predator and Shukuchi

Some of these hit in the moment they are cast, so nobody can know them. The sum over the next second was 44,608 points in the forecasts and 57,134
in the game, and in 46 of 135 seconds the two were within a tenth. So the forecast tells you the least that is coming, not the last point of
health.

### How much in the next second?

Often one number is enough: what is on its way to him, and will he live? This adds the forecast up:

```lua
local EVERYTHING = { "ability_animations", "ability_projectiles", "aura_event_dots", "modifiers", "projectiles",
                     "reflect_damage", "self_attack_cost" }

-- the damage on its way to `unit` for the next `seconds`, and in how many seconds it will have used up his health, or nil
local function incoming(unit, seconds)
    local ask = { hp = Entity.GetHealth(unit), max_hp = Entity.GetMaxHealth(unit) }
    for _, name in ipairs(EVERYTHING) do ask[name] = true end
    local now, hits = GlobalVars.GetCurTime(), {}
    for _, hit in ipairs(LIB_DAMAGE_PREDICTION:predict(unit, ask).attacks) do
        local left = hit.time_to_damage - now
        if left > 0 and left <= seconds and hit.type ~= LIB_DAMAGE_PREDICTION.attack_types.heal then
            hits[#hits + 1] = { left = left, damage = (hit.damage + (hit.max_damage or hit.damage)) / 2 }
        end
    end
    table.sort(hits, function(a, b) return a.left < b.left end)
    local sum, dead_in = 0, nil
    for _, hit in ipairs(hits) do
        sum = sum + hit.damage
        if sum >= ask.hp and not dead_in then dead_in = hit.left end
    end
    return sum, dead_in
end
```

We tried it on a second test of 28 December. Eight fights in two minutes, and about four times a second the probe asked for our Lion, for a friend
next to him and for an enemy Sven. In the looks without a barrier it came out like this:

| For the next second | Real damage, on average | The sum is off by | The last 1.5 seconds going on like that are off by | The attacks in the air alone are off by |
| --- | --- | --- | --- | --- |
| our own hero | 458 | 249 | 399 | 442 |
| the friend | 409 | 327 | 336 | 388 |
| the enemy | 670 | 280 | 378 | 630 |

So it is the best of the three, and still no more than a good estimate. Not because the known hits are wrong, but because a second is long. Of the
damage of that second 53 percent stood in the answer for our own hero, 41 for the friend and 57 for the enemy. About a quarter belonged to hits
that began only after the question, and about a quarter never stood in an answer. For half a second the sum is closer: 113 off for 223, 157 for
206 and 121 for 329.

For a script that saves its hero `dead_in` counts more. Say he had 300 health left when the question was asked. In 600 of the 1,000 looks the hits
of the next second would have killed him:

| The sign | It said so | It was right | Of the 600 it found |
| --- | --- | --- | --- |
| `dead_in` for one second | 429 times | 359 times, 84 percent | 60 percent |
| the last 1.5 seconds going on like that | 603 times | 412 times, 68 percent | 69 percent |
| one of the two | 670 times | 467 times, 70 percent | 78 percent |

When `dead_in` was right it knew the moment, too: in half of the cases within 0.03 seconds for our own hero and within 0.05 for the friend.
So it is a good reason to press the expensive button. That it is quiet does not mean he is safe. (These were eight heroes who had come to
cast everything they have. A match is calmer, so expect other numbers there.)

### Who does it?

The name of the spell stands in another field for each kind of row, so look at all four:

```lua
local spell = hit.threat_name or hit.abil_name or (hit.threat_cast and hit.threat_cast.name) or (hit.mod_info and hit.mod_info.mod_name)
local from = hit.attacker or (hit.mod_info and hit.mod_info.attacker)
```

For an effect that ticks `mod_info` has all of it: `mod`, `mod_name`, the spell as `mod_abil`, and `attacker`, who put it there. That kind of row
has no `attacker` of its own. A spell being cast has its record in `threat_cast`, with `name`, `caster`, `ability` and the times. The row of an
aura names the hero and not the spell. `hit.type` is a number of `LIB_DAMAGE_PREDICTION.attack_types`: `modifier` is 7, `ability_anim` 13, `proj`
(an attack in the air) 5, and `heal`, 15, is no damage at all.

### What to keep in mind

- **Hand over `hp` every time.** Without it the function raises an error as soon as it finds one attack.
- **Two options look like switches and are none.** `movement_max_units` wants a number and `player_ref` a unit, and with `true` in their place every
  forecast fails. Eight more did nothing we could see: `predict_count`, `projectile_filter`, `cleave`, `horizon`, `movement`, `movement_scan_heroes`,
  `heals` and `need_risk`.
- **The clock is `GlobalVars.GetCurTime`**, not `GameRules.GetGameTime`.
- **The hit comes a little before its time.** For effects, spells and melee attacks it was one update of the game, 0.033 seconds. Of 41 rows that
  were due within one update 24 had landed before we looked. So a row that is due now is most likely in the health already. Do not count it twice.
- **It is one table per unit**, filled again with the next call. Copy what you want to keep, and read one answer before you ask for the next.
- **`forecast.lethal_curtime`** is the time at which the unit will be dead when nothing changes. It is empty unless the hits add up to that. It
  was there in 2 of the 201 forecasts for our Lion, and the hits that came added up to his health 4.0 seconds before it once and 1.1 seconds after
  it the other time.
- **An attack after the next one** takes for granted that nobody walks away and nobody stops. In the fights of 28 December most of them came. In
  the three demo games before it was 19 of 34, and in one of those our Lion walked away. The next one was right in 15 of 17. Your own shots at an
  enemy landed 0.24 to 0.59 seconds later than named in five of six cases.
- **One question costs about a quarter of a millisecond.** The middle value was 0.10 ms with nothing on its way, 0.16 with 1 to 9 hits in the
  answer, 0.27 with 10 to 29 and 0.54 with 30 to 59, over 1,219 questions on one computer. Once it took 14 ms. That is fine for one hero a few
  times a second, and too much for all ten in every update.
- **Two scripts can ask about the same unit.** 406 times the probe asked for everything, then with `hp` and `max_hp` alone, and then for
  everything again, all in one update. The last answer was the first one every time.
- **A barrier is off already.** Of 28 hits that we saw in the answers both with and without a barrier against them, 25 were smaller with one. An
  attack of Sven went from 293 to 118, and the ticks of a poison to 0. So do not take the barrier off a second time. And do not count your damage
  with `OnEntityHurt` alone: a hit that a barrier takes whole is not reported at all (46 times), and one it takes in part mostly with what came
  through.
- **How fast an attack flies** `LIB_DAMAGE_PREDICTION.get_proj_speed(unit)` knows better than `NPC.GetAttackProjectileSpeed`. The documented call
  said 900 for an Outworld Destroyer with a Witch Blade and the function 1,200. The 300 are the `projectile_speed` of the item. We did not measure
  a shot.

### The size of an attack

It is an estimate, within 3 percent or 2 points for 95 of 258 attacks in the demo games up to 27 December. `damage` is the least an attack does
when nothing blocks it and `max_damage` the most, 5 to 8 percent apart, and the real ones lay in the middle. For ten of the eleven pairs of heroes
we had by then the least was `NPC.GetTrueDamage` times the armor multiplier. For Clockwerk on Lion those two gave 86.1 and the function 94.0, and
the attacks did 95 to 96.

- **The block of a melee hero is not in it.** Every one of them has a [damage block](https://dota2.ru/mechanics/view/41-blok-urona-v-dota-2/) that
  takes 16 points off an attack, half of the time and before the armor. So where it said 47.5 for Arc Warden on a Bloodseeker, 12 attacks did 49
  to 52 and 17 did 37 to 41. What counts is how a hero fights at that moment. Lion is a ranged hero, but for 20 seconds after his Finger of Death
  he fights with his fists. In those seconds he blocked 13 of 21 plain attacks, and outside them none of 7. On 27 December it was the other way
  round: he shot at four melee heroes, and 44 of his 77 attacks came out that much smaller.
- **What comes by chance is not in it.** The forecast was 106.5 for a Drow Ranger, and four of her eleven arrows did 271 to 290.
- **What only the next attack has is in all of them.** With Dawnbreaker's Luminosity ready every attack in the list had 254. The first one did 261
  and the one after it 129. It is the same with Enchant Totem and Chilling Touch.
- An attack with Arcane Orb is one row, 318.5 in our case, and the game reports two hits for it, 106 and 269.

### Where the numbers are off

Said is what the forecast had after resistance, real is the hit the game reported.

| Source | Said | Real | Why, where we know it |
| --- | --- | --- | --- |
| Ethereal Blade | 321 | 418 | its own 30 percent more spell damage is left out |
| Freezing Field | 146, twelve times a second | 146, once in the 0.4 seconds it ran | every explosion counts as a hit, and they fall all around her. Within 600 units of her it is one in five to eight, by the spell's values |
| Sun Strike | 455 | 114 | it is split among those it hits. Here it was four, as we read it |
| Midnight Pulse, a tick | 187 each time | 186 falling to 98 | it takes a share of the health that is left. The next tick is right, the ones after it get the same number |
| Immolation, a tick | 4.7 | 2 growing to 6 | it takes 8 before resistance, and the values of the spell make 10 |
| Spirit Siphon, a tick | 46 | 33 | |
| Curse of the Forest, a tick | 14 to 16 | 7 to 9 | it takes 24 a second, and 12 (`treant_damage_per_second`) fits most ticks |
| Snakebite, a tick | 48 | 24 | twice the damage in the second test too, 22 for 11 |
| Giant's Ring, each half second | 83 | 42 | it is the damage of a whole second |
| Overwhelming Blink, a tick | 15.4 | 21 | it takes a sixth of the strength, and one part in 4.5 fits |
| Incendiary Bomb, a tick | 14.5 | 19 | Roshan's Revenge Roar puts 30 percent on top, and the forecast does not know it |
| Dismember, a tick | 75.3 | 67 to 72 | |
| Echo Slash, the echo | 131.7 | 125 | |
| Mystic Flare, a tick | 62 | 16 | as we read it, it is split among those who stand in it |
| Sanity's Eclipse | 155 and 191 | 344 and 589 | |
| Stifling Dagger | 36 | 85 | |
| Liquid Ice, a tick | 11 | 22 | |

One more is off in time: Shadow Strike ticks every 3.0 seconds, and the rule says 2.7. And like the calculator above, the rule for Ink Swell
leaves out the 40 percent of the Shard.

## The rule of a single spell

Behind the forecast stand tables with one small rule per spell, and you can ask each of them yourself. The everything probe did, with made up
records, and worked out what should come from the values in the game:

| Table | What a rule says | Rules in the game | Right | Differ |
| --- | --- | --- | --- | --- |
| `DANGEROUSES_LIB.dodgeable` | how much a dangerous spell does, when it lands, how long it can be dodged | 173 | 70 | none |
| `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers` and `target_bonus_damage_modifiers` | what an effect or an item adds to one attack | 54 | 25 | none |
| `LIB_DAMAGE_PREDICTION.aura_event_dots` | radius, pace and damage of an aura or a channelled area | 45 | 39 | 1 |
| `LIB_DAMAGE_PREDICTION.modifier_custom_damage`, `modifier_custom_info`, `modifier_custom_die_time` | damage, pace and end of an effect that ticks | 100 | 28 | 6 |
| `XHelpers.XAbility.<table>.<spell>.override_value` | a radius, speed, length or duration that depends on something | 40 | 35 | 1 |
| `GTD.dot_meta` | what a spell does over time, together with its first hit | 27 | 15 | none |
| `LIB_DAMAGE_PREDICTION.reflect_handlers` | what comes back of a hit | 18 | 12 | 2 |

"Right" means that the number is the one the spell's values make, or that the game did what the rule says. For the others there was nothing to
hold the answer against, or it said 0 and that can be so for our made up record. The notes at the functions say for each one what it was.

They know things that stand in no single value. Bristleback's Prickly makes Quill Spray stronger by 5 percent and half a percent per hero level.
Earth Splitter takes a quarter of the target's full health as physical and a quarter as magical damage. The lines of Requiem of Souls come back
only with the Scepter, after 2.2 seconds. And they have three habits to know about:

- the bonus damage of an attack comes back less what the target's armor or resistance takes
- a rule of `DANGEROUSES_LIB` that names a time gives the game's clock for one spell and the seconds that are left for the next. The note at each
  one says which
- asked by its name instead of the live spell a rule can answer `nan`. That is no number, and every comparison with it is false. `value ~= value`
  is true for nothing else, so test with that

### The numbers in `target_proj_table`

The rules for spells in the air have no names there, their keys are numbers. In the definitions they are functions such as
`Rule_7155563501833808415.custom_damage`. Each number is the game's own for a particle: the hash of its path (MurmurHash64B with the seed
0xEDABCDEF, read as a signed number), here `particles/units/heroes/hero_sniper/sniper_assassinate.vpcf`, the bullet of Assassinate. The documented
callback `OnProjectile` sends the same number as `particleSystemHandle`. The note at each of the 18 rules names its spell. The definitions in
UCZone's VS Code extension know a call for it, `Utils.ResourceIdFromName(path)`, which we have not tried.

## Where will he be?

`helpers.predict_pos` sounds like the answer to every skill shot. We held 127,436 of its forecasts against two plain guesses, over
twenty-three matches. In 94,804 of them the hero had moved, and only those are in this table. It says how many units off each guess was on
average:

| Match | `predict_pos`, 0.5 s ahead | he runs straight on | he stays | `predict_pos`, 1.0 s ahead | he runs straight on | he stays |
| --- | --- | --- | --- | --- | --- | --- |
| 21 December, two matches | 247 | 252 | 325 | 503 | 509 | 577 |
| 22 December, first | 79 | 84 | 160 | 186 | 192 | 273 |
| 22 December, second | 79 | 84 | 158 | 185 | 190 | 268 |
| 23 December, Queen of Pain | 83 | 88 | 170 | 200 | 205 | 296 |
| 23 December, Sniper and Grimstroke | 81 | 87 | 156 | 195 | 201 | 264 |
| 23 December, Legion Commander | 86 | 91 | 168 | 206 | 211 | 292 |
| 23 December, Ancient Apparition and Arc Warden | 81 | 87 | 164 | 213 | 219 | 298 |
| 24 December, first | 93 | 98 | 175 | 204 | 209 | 290 |
| 24 December, second | 93 | 98 | 168 | 242 | 248 | 310 |
| 24 December, third and fourth | 79 | 82 | 159 | 194 | 198 | 277 |
| 26 December, Undying and Beastmaster | 92 | 97 | 167 | 202 | 208 | 270 |
| 27 December, first and second | 87 | 92 | 173 | 188 | 194 | 285 |
| 27 December, third | 83 | 88 | 156 | 204 | 209 | 273 |
| 27 December, fourth and fifth | 81 | 86 | 161 | 204 | 208 | 287 |
| 28 December, Viper and Arc Warden | 84 | 89 | 165 | 195 | 200 | 280 |

Three to six units better than a straight line, every time, and that is as good as nothing. It says less about the function than about
people: in half a second a player turns. Aim for the moment he can not turn.
