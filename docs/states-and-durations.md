# States and how long they last

"Is he stunned, and for how long?" is the question a brain asks most often. The framework answers the first half well and the second
half badly.

## Is the state there?

Ask the documented API. It has every state, and it will be there tomorrow:

```lua
local S = Enum.ModifierState

if NPC.HasState(enemy, S.MODIFIER_STATE_STUNNED) or NPC.HasState(enemy, S.MODIFIER_STATE_HEXED) then end
if XHelpers.XNPC:IsRooted(enemy) then end        -- the framework's word for the state ROOTED
if XHelpers.XNPC:IsDisabled(enemy) then end      -- stunned, hexed, taunted or feared
```

The framework had a helper for nearly every state, such as `LIB_HEROES_DATA.helpers.is_stunned(enemy)`. Since 24 December none of them is there, and
[without the helpers](without-the-helpers.md) has the documented call for each, with a small file that saves you the typing. What this page says about
them is from the ten matches and three demo games before. It is worth knowing when you read an old script, and because the record of your own hero
has functions of the same names that make the same mistakes: [see below](#the-record-of-your-own-hero).

In more than 26,000 looks `is_stunned`, `is_hexed`, `is_silenced`, `is_rooted`, `is_disarmed`, `is_magic_immune`, `is_invulnerable` and
`is_taunted` were right every time, each with a hundred looks or more in which the answer was yes. What the words mean was the thing to watch:

- `is_bkb` is debuff immunity, what Black King Bar gives today. For magic immunity ask `is_magic_immune`.
- `is_doomed` says yes for every muted unit.
- `is_stunned` includes the hex unless you pass `true`.
- `IsDisabled` should know a nightmare too, by its description. The only one in our games came together with a stun, so that is open.
  `XHelpers.XNPC:IsNightmared` knew it.
- `is_ghosted` counts Necrophos's Ghost Shroud too, not only Ghost Scepter.
- `is_nonrootable` reads the state UNSLOWABLE, the same one as `is_nonslowable`. It says nothing about roots.
- `can_attack` answers yes, no or nothing, and it said yes in the middle of the hero's own attack. So it does not mean "free now".

A good first filter for a target is what `is_interactable(unit)` asked: alive, visible, selectable, not invulnerable and not out of the game.

## How long does it last?

Do not take this from the framework. What counts are the moments in which the state was there, and there six of its functions missed. How
many depends on who plays:

| Function | Missed on 21 December (two matches) | On 22 December (two) | On 23 December (six) | In all ten |
| --- | --- | --- | --- | --- |
| `silence_duration` | 136 of 160 | 40 of 157 | 299 of 730 | 475 of 1,047 |
| `root_duration` | 53 of 168 | 32 of 192 | 183 of 435 | 268 of 795 |
| `control_duration` (stun, hex, taunt and root) | 164 of 503 | 45 of 413 | 402 of 1,669 | 611 of 2,585 |
| `stun_duration` (stun and hex) | 106 of 354 | 13 of 254 | 219 of 1,027 | 338 of 1,635 |
| `taunt_duration` | no taunt came up | no taunt came up | 46 of 324 | 46 of 324 |
| `hex_duration` | 12 of 50 | 0 of 16 | 0 of 34 | 12 of 100 |

Nearly every miss is the dangerous kind of wrong: it answered 0 for a hero who was rooted for another 2.3 seconds. In the demo games every
stun and every hex of a Lion came out right. That is why testing in the demo game alone is not enough, and one good match is not enough
either.

We know two reasons by now.

**They say 0 while the hero is invulnerable.** `stun_duration` and `control_duration` do that, and it looks as if it is on purpose: you can not hit
him anyway. But he can not act either, in Invoker's Tornado, under Eul's Scepter, in Phantom Lancer's Doppelganger, in the tenth of a second in
which Manta Style makes its illusions. If you want to know when he is free again, that 0 is wrong. It is behind 173 of the 232 misses that
`stun_duration` had on 22 and 23 December.

**They go by a list of modifiers they know.** A hold from another spell reads as 0. That is a guess, but the holds they missed have names now:

- **Roots:** Bex's Cosmic Horrors (`modifier_bex_cosmic_horrors_rooted`), which was behind 27 of the 28 misses the probe wrote out in the two
  matches against a Bex and behind 11 of 17 in the one with a Bex on our side, where it left out the same root on all five enemies. Treant
  Protector's Leech Seed (`modifier_treant_leech_seed_slow`), the root Meat Hook puts on Pudge himself
  (`modifier_pudge_meat_hook_followthrough`), a neutral creep's root (`modifier_spawnlord_master_freeze_root`), Naga Siren's Song of the Siren
  (`modifier_naga_siren_song_of_the_siren`), which roots, stuns and makes invulnerable at once, and heroes in the middle of their own move,
  Void Spirit (`modifier_void_spirit_dissimilate_phase`) and Techies (`modifier_techies_suicide_leap`).
- **Silences:** mostly those that are one part of something else. A hex (`modifier_sheepstick_debuff`, `modifier_hexxed`), a pull
  (`modifier_enigma_black_hole_pull`, `modifier_ringmaster_wheel_mesmerize_pull`, `modifier_void_spirit_aether_remnant_pull`), a fear
  (`modifier_ringmaster_tame_the_beasts_fear`, `modifier_dark_willow_debuff_fear`, `modifier_lone_druid_savage_roar`), Ringmaster's box
  (`modifier_ringmaster_the_box_buff`), Legion Commander's Duel (`modifier_legion_commander_duel`). But also Kez's Talon Toss
  (`modifier_kez_talon_toss_silence`), the Crystal Clone of Crystal Maiden (`modifier_crystal_maiden_crystal_clone_statue`), the decoy of
  a Hoodwink (`modifier_hoodwink_decoy_illusion`) and `modifier_radigull_eggstremism_slow`. In the match with the Duel and an enemy
  Ringmaster it missed 100 of 103.
- **Stuns:** the push of Beastmaster's Primal Roar (`modifier_beastmaster_prima_roar_push`), other pushes (`modifier_knockback`), the hop of
  Snapfire's cookie (`modifier_snapfire_firesnap_cookie_short_hop`), Winter Wyvern's Cold Embrace (`modifier_winter_wyvern_cold_embrace`), a
  neutral creep's stun (`modifier_frogmen_arm_of_the_deep_stun`) and the moment in which Bex grows into Howling Mass
  (`modifier_bex_howling_mass_transform`).
- **Taunts:** Winter Wyvern's Winter's Curse, 0 in all 46 looks. For a hero in Axe's Berserker's Call or in Legion Commander's Duel it was
  right in all 278.

The documented API has the right answer:

```lua
local S = Enum.ModifierState
local function held_for(unit)
    local left = NPC.GetStatesDuration(unit, { [S.MODIFIER_STATE_STUNNED] = true, [S.MODIFIER_STATE_HEXED] = true })
    return math.max(left[S.MODIFIER_STATE_STUNNED] or 0, left[S.MODIFIER_STATE_HEXED] or 0)
end
```

For six holds it is the other way round, and the framework knows more than the state:

- **Black Hole** renews its stun all the time, so the documented call never says more than half a second. `stun_duration` knows the spell and
  counts down from almost 4 seconds. Most of its misses that were written out in the match with an Enigma are Black Holes. It can not know that
  somebody will break the channel.
- **Winter's Curse, the pull of Void Spirit's Aether Remnant and the pull of Ringmaster's Wheel of Wonder** are no stun for the game. The curse
  carries the state TAUNTED, the two pulls COMMAND_RESTRICTED. The hero can not act all the same, and `stun_duration` has the time. In the
  matches of Sniper, Grimstroke and Legion Commander it did so in 125 looks, and every one the probe wrote out was one of these three. If you
  stay with the documented call, ask it for these two states as well. We have not tried COMMAND_RESTRICTED yet.
- **Legion Commander in her own Duel** is not taunted for the game, only the one she caught is. `taunt_duration` and `control_duration` give the
  time of the Duel for both.
- **A fear**, Dark Willow's Terrorize or Lone Druid's Savage Roar, is no stun for the game but the state FEARED. `my_hero:stun_duration()` gave its
  time in the four looks that were written out. For the documented call it is one state more to ask for.

Some duration functions of the framework are fine. `ghost_duration` is, and `XHelpers.XNPC:GetFlyDuration` and `GetInvisibilityDuration` were
right in every look. `tornado_duration` was right in all 76 looks at a hero in Invoker's Tornado or under Eul's Scepter, 18 of them at our own
hero, and it is the one that tells you when he comes down.

Two are fine for the thing they are named after and not for the state behind it:

- `bkb_duration` was right for Black King Bar. But others are debuff immune too: in the matches of Sniper and Grimstroke it said 0 in 28 looks
  at a hero who was, probably Ringmaster in the middle of Tame the Beasts and the copies of Grimstroke's Dark Portrait. Ask
  `NPC.GetStatesDuration` with DEBUFF_IMMUNE.
- `astral_duration`, for a hero who is out of the game, was right for Astral Imprisonment. It leaves out the moment in which illusions are made,
  Doppelganger, Void Spirit's Dissimilate, Ringmaster's Funhouse Mirror and Riki's Tricks of the Trade. Ask with OUT_OF_GAME.

### The record of your own hero

The helpers are gone, but the record of your own hero has the same functions, and those are still there: `my_hero:stun_duration()` and its
neighbours. They make the same mistakes. This is how often they were right in our games up to 28 December, for the looks in which there was
something to say:

| Function | Right | What it missed |
| --- | --- | --- |
| `hex_duration` | 40 of 40 | |
| `tornado_duration` | 18 of 18 | |
| `bkb_duration` | 41 of 41 | nothing. Black King Bar 34 times, and seven times, by its 5 seconds, an Omniknight's Martyr |
| `taunt_duration` | 91 of 91 | nothing. It also gives a time for Legion Commander in her own Duel, who is not taunted for the game |
| `stun_duration` (stun and hex) | 307 of 336 | a push, Spirit Breaker's Greater Bash among them, a stun inside Ringmaster's box, a neutral creep's stun, Roshan's grab |
| `invul_duration` | 73 of 78 | Naga Siren's Song of the Siren, and the flight of a Fallen Sky |
| `control_duration` (stun, hex, taunt and root) | 476 of 528 | what `stun_duration` and `root_duration` miss |
| `root_duration` | 133 of 158 | Bex's Cosmic Horrors, the Song of the Siren and Leech Seed |
| `silence_duration` | 99 of 228 | nearly every silence that is a part of something else |

The last line is the one to remember. In the last two matches of 24 December `silence_duration` said 0 in all 32 looks at our silenced Arc Warden, and
every one that was written out was a hex, a fear or Ringmaster's box. On 26 December it was 0 again in all 33 looks in Legion Commander's Duel, under
a Lion's hex and in Ringmaster's box, and right in the 16 under a silence that is nothing else. On 27 December it said 0 under a Lion's hex once more,
and on 28 December for a Viper in Legion Commander's Duel. `my_hero:is_silenced()` was right in all of them. So ask the record whether, and the
documented call for how long.

Only for one state ask somebody else. `my_hero:is_invisible()` goes by the modifier that hides him. Dust of Appearance takes the state away and
leaves the modifier, in 49 of the 50 such moments that were written out. So it went on saying yes for a Viper whom everybody could see.
`NPC.HasState` with INVISIBLE is right.

There is one kind of hold where the record is the better one. Some effects have no end of their own, because the game renews them for as long as you
stand in a field or somebody holds you. For those the documented call says 0 seconds. The record gives the time the field has left:

| What holds you | The documented call | The record |
| --- | --- | --- |
| Riki's Smoke Screen | silenced, for 0 seconds | `silence_duration` 4.3, 2.6, 5.7 seconds |
| Disruptor's Static Storm | silenced, for 0 seconds | `silence_duration` 5.8 seconds, a second later 4.7 |
| Faceless Void's Chronosphere | stunned, for 0 seconds | `stun_duration` 1.95 seconds |
| Tiny's Toss | stunned, for 0 seconds | `stun_duration` 0.97 seconds |

So a 0 from the documented call while the state is there does not mean "free now". It means that nobody wrote down an end. In that case take the
record's time, and when that is 0 too, wait for the state to go. For two holds the record said 999: the grapple of a Marci, and for a hero whom a
Bex had swallowed. Those have no end it knows.

### One more trap

`modifier_duration(unit, name)` gives the time of the modifier that `NPC.GetModifier(unit, name)` finds. When a unit carries the same
modifier more than once, that is one of them and not the one that lasts longest. The record of your own hero does it the other way round,
`my_hero:modifier_duration(name)` gives the one that lasts longest: 34.3 seconds for an Undying with several buffs of his own Decay, where
the modifier from `NPC.GetModifier` had 14.8 left. If the number matters, take the modifier you mean and use
`Modifier.GetDieTime(modifier) - GameRules.GetGameTime()`.

## How long will your own disable hold?

The number in the spell is where you start. Some things make every debuff you put on somebody last longer, and the status resistance of the target
makes it shorter. One function has both in one factor:

```lua
local X = XHelpers.XNPC
local base = Ability.GetLevelSpecialValueFor(roar, "duration")        -- 4 seconds for Primal Roar at level 3
local seconds = base * X:GetDebuffDurationMultiplier(me, enemy)       -- me is the unit of your own hero
```

It is (1 + your bonus) x (1 - his resistance). `GetDebuffDurationAmplification(unit)` has the bonus alone and `GetStatusResistance(unit)` the
resistance, both in percent. The bonuses we have met are 15 percent from the enchantment
[Timeless](https://dota2protracker.com/patches/7.42), 20 from Lion's To Hell and Back and 0.3 for each stack of Rubick's Curiosity. And the game
goes by it: with Timeless a Primal Roar of 4 seconds had 4.47 left 0.17 seconds after it hit, which makes 4.6.

One thing is missing. A [Ceremonial Robe](https://dotacoach.gg/en/items/ceremonial-robe) takes 10 percent status resistance from every enemy near
its owner, and `GetStatusResistance` said 0 in all 299 looks at a hero in that aura, where the documented property says -10. So the factor misses
it too. With the documented API you get all of it:

```lua
local P = Enum.ModifierFunction

-- how long a debuff of `base` seconds holds on this target
local function holds_for(base, caster, target)
    local longer = -(NPC.GetModifierProperty(caster, P.MODIFIER_PROPERTY_STATUS_RESISTANCE_CASTER) or 0)      -- it comes with a minus in front
    local shorter = (NPC.GetModifierProperty(target, P.MODIFIER_PROPERTY_STATUS_RESISTANCE) or 0)
                  + (NPC.GetModifierProperty(target, P.MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING) or 0)
    return base * (1 + longer / 100) * (1 - shorter / 100)
end
```

The game goes by the property. On 28 December a Death Prophet with a Robe silenced a Drow Ranger and a Mirana who stood in its aura. Her
Silence holds for 5 seconds, and when the probe looked they had 5.33 and 5.2 seconds left, which fits 5.5.

`XHelpers.XAbility:GetDisableDurationToTarget(ability, enemy)` looks up the time of the spell as well. It gives the time on this target and behind
it the plain one, 1.92 and 1.6 for the Impale of a Lion with his To Hell and Back. Look twice at Spirit Breaker: for his Greater Bash, and for
Nether Strike, which [sets one off](https://dotacoach.gg/en/heroes/spirit-breaker), `GetDisableDuration` and `GetBashDuration` say 0.5. That is
how long the push takes. The stun goes on for 0.9 to 1.5 seconds, which is the spell's value `duration`.

## Channels and teleports

Here the framework is better than the documented call: `NPC.IsChannellingAbility` does not see a teleport. These four do. In about 63,000
looks each of them was wrong once, the very moment a hero arrived who had used up his last scroll:

```lua
local X = XHelpers.XNPC
if X:IsChannellingAbilityOrItem(enemy) then end          -- a spell or an item, a teleport included
if X:IsChannellingItem(enemy) then end                   -- an item, so most of the time a teleport
local what = X:GetChannellingAbilityOrItem(enemy)        -- the spell or the item itself, or nil
local item = X:GetChannellingItem(enemy)
```

`interrupt_ability_check(target)` is not "is he channelling". It said no in all 31 looks at Lion's Mana Drain. At a channelled spell or a
teleport it said yes in all 71 looks on 21 December, in 55 of 87 on 22 December and in 215 of 292 on 23 December. For 37 of the last 77 misses
we know the spell: in the match with a Riki they fell on his Tricks of the Trade, in which nobody can touch him, while Pudge's Dismember and
Primal Beast's Pulverize got their yes. The other way round it said yes for Snapfire's Mortimer Kisses, which is no channel at all for the
documented call. So it seems to answer "is there a cast worth breaking". Why some teleports are not worth it we could not find out.

## Linken's Sphere, Lotus Orb, Black King Bar and Aeon Disk

- `NPC.IsLinkensProtected(unit)` says that the sphere is there and ready. `helpers.linken_sphere(unit)` was the same.
- `XHelpers.XNPC:GetSpellBlockCooldown(unit)` tells when a broken one is back. It gives -1 for a unit without one.
- `XHelpers.XNPC:IsAbsorbsSpells(unit)` is not about Linken's Sphere. It said no for a hero whose sphere was ready, and yes for an Anti-Mage
  behind his Counterspell.
- `XHelpers.XNPC:IsReflectsSpells(unit)` says yes for a Lotus Orb and for Counterspell. `XHelpers.XNPC:GetSpellReflectDuration(unit)` has the time
  left for both, and -1 for nothing on. Do not take the documented `NPC.IsMirrorProtected` for this. It is about Mirror Shield, and it said no for
  a Necrophos and for a Weaver with an active Lotus Orb.
- `XHelpers.XNPC:GetDebuffImmunityCooldown(unit)` is the cooldown left of Black King Bar, with a catch: it says 0 while the unit is debuff
  immune. So a 0 means "running or ready", and `XHelpers.XNPC:IsDebuffImmune(unit)` tells you which. Without the item it gives -1.
  `GetSpellReflectCooldown(unit)` does the same for a Lotus Orb or a Counterspell that is up.
- For an Aeon Disk ask whether it is off cooldown, and not whether he owns one. That is what you want to know before you spend your combo, and
  `helpers.has_aeon(unit)` did just that: right in all 31 looks at one, 21 ready and 10 on cooldown. It also said yes for a Shadow Shaman without the
  item, probably for his Fowl Play, which its description names.
