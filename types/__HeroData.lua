---@meta

---Local unit wrapper created by LIB_HEROES_DATA.init_hero. Calling the instance returns ref.
---@class __HeroData
---@field ref userdata|nil Game entity reference returned when the wrapper is called.
---@field unit_name string Internal unit name.
---@field ability_by_name table Abilities indexed by name.
---@field team integer Team number.
---@field hp number Current health.
---@field maxhp number Maximum health.
---@field player_ref userdata|nil Player reference.
---@field pos Vector Current world position.
---@field prev_pos? Vector Previously stored world position.
---@field pos_draw? Vector Position retained for rendering.
---@field mana number Current mana.
---@field max_mana number Maximum mana.
---@field mana_regen number Mana regeneration rate.
---@field hull number Collision hull size.
---@field selected_units? userdata[] Units selected by the player.
---@field player_id? integer Owner's player ID.
---@field courier? userdata Courier associated with this hero.
---@overload fun(): userdata|nil
local __HeroData = {}

---Returns the underlying self.ref when the hero record is called as a function.
---
---**In-game check:** right: gives the unit of the record.
---
---Example `heroData()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.__call`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return userdata|nil
function __HeroData.__call(self) end

---Copies fields from an existing hero record, including player, courier, abilities, health and coordinates.
---
---**In-game check:** right: the record had the health and the name of the other one afterwards.
---
---Example `heroData:_copy_from(source)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>._copy_from`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param source any
function __HeroData._copy_from(self, source) end

---Checks for the hero’s Aghanim’s Scepter upgrade.
---
---**In-game check:** right. Same as `NPC.HasScepter` (9,099 of 9,099 looks, 402 telling).
---
---Example `heroData:aghanim()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.aghanim`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.aghanim(self) end

---Calculates spell amplification through LIB_HEROES_DATA.helpers.amplify.
---
---**In-game check:** differs from the documented value in some looks, by a rule we know. Same as 1 + (`NPC.GetBaseSpellAmp` + the unique spell amplification) / 100 (8,781 of 8,781 looks, 8,781 telling).
---
---As `helpers.amplify`: 1.06 with a Kaya and 1.10 with a Kaya and Sange, where `NPC.GetBaseSpellAmp` said 0.
---
---Example `heroData:amplify()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.amplify`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return number
function __HeroData.amplify(self) end

---Estimates remaining banishment time. Flags control special modifiers and immunity checks.
---
---**In-game check:** differs in some looks. Closest to the time left of the state OUT_OF_GAME (7,410 of 7,417 looks, 40 of 42 telling).
---
---It does not know every way to be out of the game: 0 while the meteor of a Fallen Sky carried the hero (`modifier_item_fallen_sky_land`). For a hero whom Bex has swallowed (`modifier_bex_engorge_victim`) it says 999, where the documented call says 0: that one has no end of its own. Use instead: `NPC.GetStatesDuration` with `MODIFIER_STATE_OUT_OF_GAME`.
---
---Example `heroData:astral_duration(include_unsafe_mods, disable_bkb_check)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.astral_duration`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param include_unsafe_mods? boolean
---@param disable_bkb_check? any
---@return number
function __HeroData.astral_duration(self, include_unsafe_mods, disable_bkb_check) end

---Resolves attack range through the shared unit calculation.
---
---**In-game check:** differs in some looks. Closest to `NPC.GetAttackRange` + `NPC.GetAttackRangeBonus` + `NPC.GetHullRadius` (8,900 of 9,099 looks, 8,900 of 9,099 telling).
---
---As `helpers.get_attack_range` it counts the extra range of Ancient Apparition's Chilling Touch, but not always: in 199 of the 308 looks of his match it was 60 to 150 more than the documented calls make, in the others it was their 699. Perhaps it counts while the spell is ready, which is a guess. It differed only in two of the six matches of 23 December, and agreed in all 5,459 looks since.
---
---Example `heroData:attack_range()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.attack_range`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return number
function __HeroData.attack_range(self) end

---Looks up the primary attribute and calls its value calculator.
---
---**In-game check:** right. Same as the total of the primary attribute, the sum of all three for a universal hero (8,781 of 8,781 looks, 8,781 telling).
---
---The intelligence of Queen of Pain, Outworld Destroyer, Lion and Ancient Apparition, the strength of Legion Commander, and all three together for Arc Warden, a universal hero. The shared `helpers.attribute` shows the rule for the others.
---
---Example `heroData:attribute()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.attribute`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return number
function __HeroData.attribute(self) end

---Returns the remaining duration of Black King Bar–style immunity.
---
---**In-game check:** right. Same as the time left of the state DEBUFF_IMMUNE (9,095 of 9,095 looks, 41 telling).
---
---Example `heroData:bkb_duration()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.bkb_duration`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return number
function __HeroData.bkb_duration(self) end

---Checks Lotus Orb and optionally includes a ready Mirror Shield.
---
---**In-game check:** right. Same as `modifier_item_lotus_orb_active` is on the unit (7,416 of 7,416 looks, 11 telling). With its argument `true`: `modifier_item_lotus_orb_active` is on the unit (7,416 of 7,416 looks, 11 telling).
---
---It says yes for a Lotus Orb that is on your own hero, and nil where a no is declared.
---
---**Correction:** The declared return is `boolean`. It answers nil when there is nothing to report.
---
---Example `heroData:can_reflect_ability(include_mirror_shield)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.can_reflect_ability`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param include_mirror_shield boolean
---@return boolean|nil
function __HeroData.can_reflect_ability(self, include_mirror_shield) end

---Returns the longest remaining stun, hex, taunt or root duration. Hex can be excluded.
---
---**In-game check:** differs in some looks. Closest to the longest time left of STUNNED, HEXED, TAUNTED and ROOTED, and 0 while the hero is invulnerable (8,688 of 8,778 looks, 476 of 528 telling).
---
---Three of its misses have a name: the stun of a push (`modifier_knockback`), that of Spirit Breaker's Greater Bash (`modifier_spiritbreaker_greater_bash_knockback`) and the root of Bex's Cosmic Horrors (`modifier_bex_cosmic_horrors_rooted`). It also gives a time for holds that set none of these states: a fear (`modifier_dark_willow_debuff_fear`, `modifier_lone_druid_savage_roar`), the pull of Void Spirit's Aether Remnant, that of Ringmaster's Wheel of Wonder, and Legion Commander's own Duel while she fights it. It differed on five days up to 28 December, and agreed in all 87 looks of the demo game since, 20 of them telling. Use instead: `NPC.GetStatesDuration` with the states you care about.
---
---Example `heroData:control_duration(ignore_hex)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.control_duration`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param ignore_hex? boolean
---@return number
function __HeroData.control_duration(self, ignore_hex) end

---Measures XY distance from the stored hero position to an entity’s current position.
---
---**In-game check:** agrees so far, not proven. Same as the distance with height (9,094 of 9,095 looks, none telling).
---
---The probe only asked for the distance of the hero to itself, which is 0. Once it said 10.997, see `distance_2d`.
---
---Example `heroData:dist_to(ent)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.dist_to`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param ent userdata Entity under consideration.
---@return number
function __HeroData.dist_to(self, ent) end

---Measures the XY length of the position difference using the same formula as dist_to.
---
---**In-game check:** agrees so far, not proven. Same as the distance on the map plane (9,090 of 9,093 looks, none telling).
---
---The probe only asked for the distance of the hero to itself, which is 0. Twice it said something else, 5,472 and 10.997. That fits a record that still held the last place, after a teleport and after one step, which is a guess.
---
---Example `heroData:distance_2d(ent)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.distance_2d`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param ent userdata Entity under consideration.
---@return number
function __HeroData.distance_2d(self, ent) end

---Finds enemy heroes in range. Flags can exclude illusions and dormant entities.
---
---**In-game check:** right. Same as those in the circle that are in sight, without illusions (7,415 of 7,415 looks, 2,500 telling).
---
---The cleanest way to ask who is near you: it was right in every look, where the area functions of `XHero` and `XNPC` were not. Asked with `true` for both `exclude_illusions` and `exclude_dormant`.
---
---Example `heroData:enemy_heroes_in_radius(radius, exclude_illusions, exclude_dormant)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.enemy_heroes_in_radius`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param radius number Radius around the center point.
---@param exclude_illusions boolean
---@param exclude_dormant boolean
---@return userdata[]
function __HeroData.enemy_heroes_in_radius(self, radius, exclude_illusions, exclude_dormant) end

---Rebuilds ability lists and facet information, binds them to the unit and fills the main hero fields.
---
---**In-game check:** right: the record had the unit's own health afterwards.
---
---Example `heroData:full_reinit(ref)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.full_reinit`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param ref any
function __HeroData.full_reinit(self, ref) end

---Looks up ability_by_name. Returns an __AbilityData wrapper by default or a raw reference on request.
---
---**In-game check:** right: the record of the ability, or the ability itself with `return_raw_ability`.
---
---The spelling mistake in the name is the game's own.
---
---Example `heroData:get_abiltiy_by_name(name)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.get_abiltiy_by_name`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@param return_raw_ability? boolean
---@return __AbilityData|userdata|nil
function __HeroData.get_abiltiy_by_name(self, name, return_raw_ability) end

---Returns the remaining duration of ethereal form.
---
---**In-game check:** right. Same as the time left of `modifier_item_ethereal_blade_ethereal` (9,093 of 9,093 looks, 3 telling).
---
---Example `heroData:ghost_duration()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.ghost_duration`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return number
function __HeroData.ghost_duration(self) end

---Returns the remaining hex duration.
---
---**In-game check:** right. Same as the time left of the state HEXED (9,095 of 9,095 looks, 40 telling).
---
---Example `heroData:hex_duration()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.hex_duration`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return number
function __HeroData.hex_duration(self) end

---Binds a hero record, reuses cached data by unit reference or runs full initialization.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `heroData:init(init_ref)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.init`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param init_ref any
function __HeroData.init(self, init_ref) end

---Returns the longer of the remaining banishment and airborne durations.
---
---**In-game check:** differs in some looks. Closest to the time left of the state INVULNERABLE (9,085 of 9,095 looks, 73 of 78 telling).
---
---Right in Invoker's Tornado. Under Naga Siren's Song of the Siren (`modifier_naga_siren_song_of_the_siren`), which makes your hero invulnerable as well, it said 0 in all three looks, and also while the meteor of a Fallen Sky carried him (`modifier_item_fallen_sky_land`). 999 for a hero whom Bex has swallowed (`modifier_bex_engorge_victim`), which has no end of its own. Use instead: `NPC.GetStatesDuration` with INVULNERABLE.
---
---Example `heroData:invul_duration(include_unsafe_mods, disable_bkb_check)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.invul_duration`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param include_unsafe_mods? boolean
---@param disable_bkb_check? any
---@return number
function __HeroData.invul_duration(self, include_unsafe_mods, disable_bkb_check) end

---Calls Entity.IsAlive through pcall and returns false on error.
---
---**In-game check:** agrees so far, not proven. Same as `Entity.IsAlive` (9,099 of 9,099 looks, 9,099 telling).
---
---Example `heroData:is_alive()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_alive`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_alive(self) end

---Checks for immunity to regular attacks.
---
---**In-game check:** right. Same as the state ATTACK_IMMUNE (9,097 of 9,097 looks, 460 telling).
---
---Example `heroData:is_attack_immune()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_attack_immune`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_attack_immune(self) end

---Checks state 56, which the library associates with immunity from Black King Bar.
---
---**In-game check:** right. Same as the state DEBUFF_IMMUNE (9,095 of 9,095 looks, 41 telling).
---
---Example `heroData:is_bkb()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_bkb`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_bkb(self) end

---Checks whether the hero is channeling an ability.
---
---**In-game check:** right. Same as `NPC.IsChannellingAbility` (9,095 of 9,095 looks, 86 telling).
---
---Example `heroData:is_channeling()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_channeling`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_channeling(self) end

---Checks whether the hero is disarmed.
---
---**In-game check:** right. Same as the state DISARMED (9,098 of 9,098 looks, 597 telling).
---
---Example `heroData:is_disarmed()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_disarmed`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_disarmed(self) end

---Checks MUTED, which prevents item use. The recovered code does not test the effect’s source.
---
---**In-game check:** right. Same as the state MUTED (9,093 of 9,093 looks, 177 telling).
---
---As the helper of the same name: yes for every muted hero, Doom or not. In our games that was a hex, a fear or Ringmaster's box.
---
---Example `heroData:is_doomed()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_doomed`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_doomed(self) end

---Looks for an active ethereal modifier from ghost_list.
---
---**In-game check:** right. Same as `modifier_item_ethereal_blade_ethereal` is on the unit (9,093 of 9,093 looks, 3 telling).
---
---Example `heroData:is_ghosted()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_ghosted`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_ghosted(self) end

---Tests interaction eligibility through NPC.IsInterractable.
---
---**In-game check:** answers, gave `true`.
---
---The spelling mistake in the name is the game's own.
---
---Example `heroData:is_interractable()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_interractable`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_interractable(self) end

---Checks invisibility while accounting for revealing effects in anti_invis_list.
---
---**In-game check:** differs in some looks. Closest to the state INVISIBLE (9,091 of 9,097 looks, 247 of 248 telling).
---
---It seems to go by the modifier and not by the state. Dust of Appearance takes the state INVISIBLE off a hero and leaves the modifier that hid him, in 49 of the 50 such moments that were written out up to 28 December. On that day this one went on saying yes in five looks at Viper while the state said no, and the look that was written out was a Moonlight Shadow (`modifier_invisible`) with the Dust on him. Once, on 27 December, it said no although the state was there. Use instead: `XHelpers.XNPC:IsInvisible`, or `NPC.HasState` with `MODIFIER_STATE_INVISIBLE`.
---
---Example `heroData:is_invisible()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_invisible`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_invisible(self) end

---Checks the invulnerability flag and special entities including Phoenix’s sun form.
---
---**In-game check:** right. Same as the state INVULNERABLE (9,098 of 9,098 looks, 508 telling).
---
---Example `heroData:is_invulnerable()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_invulnerable`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_invulnerable(self) end

---Checks for modifier_item_lotus_orb_active in the hero’s modifier cache.
---
---**In-game check:** right. Same as `modifier_item_lotus_orb_active` is on the unit (9,095 of 9,095 looks, 11 telling).
---
---The documented `NPC.IsMirrorProtected` does not answer this question. It is about Mirror Shield, and it said no for everybody we saw with an active Lotus Orb.
---
---Example `heroData:is_lotus_protected()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_lotus_protected`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_lotus_protected(self) end

---Checks the MAGIC_IMMUNE state through NPC.HasState.
---
---**In-game check:** agrees so far, not proven. Same as the state MAGIC_IMMUNE (9,098 of 9,098 looks, none telling).
---
---Example `heroData:is_magic_immune()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_magic_immune`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_magic_immune(self) end

---Checks whether the unit’s health bar is suppressed by an active state.
---
---**In-game check:** right. Same as the state NO_HEALTH_BAR (9,096 of 9,096 looks, 89 telling).
---
---Example `heroData:is_no_hp_bar()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_no_hp_bar`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_no_hp_bar(self) end

---Checks UNSLOWABLE, just like is_nonslowable. This result cannot establish root immunity.
---
---**In-game check:** right. Same as the state UNSLOWABLE (9,093 of 9,093 looks, 1 telling).
---
---Example `heroData:is_nonrootable()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_nonrootable`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_nonrootable(self) end

---Checks for immunity to movement slows.
---
---**In-game check:** right. Same as the state UNSLOWABLE (9,093 of 9,093 looks, 1 telling).
---
---Example `heroData:is_nonslowable()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_nonslowable`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_nonslowable(self) end

---Checks OUT_OF_GAME and special entities including Phoenix’s sun form.
---
---**In-game check:** right. Same as the state OUT_OF_GAME (9,097 of 9,097 looks, 471 telling).
---
---Example `heroData:is_out_of_game()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_out_of_game`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_out_of_game(self) end

---Checks whether the hero’s passive abilities are disabled.
---
---**In-game check:** right. Same as the state PASSIVES_DISABLED (9,096 of 9,096 looks, 69 telling).
---
---Example `heroData:is_passive_disabled()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_passive_disabled`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_passive_disabled(self) end

---Checks for any of ROOTED, FROZEN or TETHERED.
---
---**In-game check:** right. Same as rooted, frozen or tethered (9,095 of 9,095 looks, 315 telling).
---
---Example `heroData:is_rooted()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_rooted`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_rooted(self) end

---Checks whether the hero is silenced.
---
---**In-game check:** right. Same as `NPC.IsSilenced` (9,095 of 9,095 looks, 327 telling).
---
---Example `heroData:is_silenced()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_silenced`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_silenced(self) end

---Checks for a stun or hex by default. With only_stun set, checks only for a stun.
---
---**In-game check:** right. Same as stunned or hexed (9,095 of 9,095 looks, 486 telling).
---
---Example `heroData:is_stunned(only_stun)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_stunned`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param only_stun? any
---@return boolean
function __HeroData.is_stunned(self, only_stun) end

---Checks whether the hero is taunted into attacking a specific target.
---
---**In-game check:** right. Same as the state TAUNTED (9,096 of 9,096 looks, 92 telling).
---
---Example `heroData:is_taunted()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_taunted`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_taunted(self) end

---Checks whether the hero is unavailable for selection.
---
---**In-game check:** right. Same as the state UNSELECTABLE (9,096 of 9,096 looks, 107 telling).
---
---Example `heroData:is_unselectable()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_unselectable`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_unselectable(self) end

---Checks both general and enemy-specific targeting restrictions.
---
---**In-game check:** right. Same as the state UNTARGETABLE (9,095 of 9,095 looks, 37 telling).
---
---Example `heroData:is_untargetable()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_untargetable`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_untargetable(self) end

---Checks whether enemies are prevented from targeting the hero.
---
---**In-game check:** agrees so far, not proven. Same as the state UNTARGETABLE_ENEMY (9,093 of 9,093 looks, none telling).
---
---Example `heroData:is_untargetable_to_enemy()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.is_untargetable_to_enemy`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.is_untargetable_to_enemy(self) end

---Looks up an item record by name. Raw reference mode normally requires an active inventory slot.
---
---**In-game check:** differs in some looks. With `give_ref`: `NPC.GetItem` (4,101 of 6,539 looks, 4,101 of 6,539 telling).
---
---With `give_ref` it gives the item itself, without it a record. By its description it then wants the item in an active slot, which fits the looks in which it gave nothing. At the beginning of some matches it often gave another item than `NPC.GetItem`, with Arc Warden for half an hour. Probably the hero had two of that name: Legion Commander did carry two Gauntlets and two Iron Branches then. That is a guess.
---
---Example `heroData:item(name, give_ref, ignore_slot_check_for_give_ref_arg)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.item`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@param give_ref boolean
---@param ignore_slot_check_for_give_ref_arg boolean
---@return table|userdata|nil
function __HeroData.item(self, name, give_ref, ignore_slot_check_for_give_ref_arg) end

---Tests spell block protection through NPC.IsLinkensProtected.
---
---**In-game check:** agrees so far, not proven. Same as `NPC.IsLinkensProtected` (9,095 of 9,095 looks, none telling).
---
---Example `heroData:linken_sphere()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.linken_sphere`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.linken_sphere(self) end

---Checks Mirror Shield’s presence, cooldown and readiness. Also returns the item record on success.
---
---**In-game check:** agrees so far, not proven. Same as `NPC.IsMirrorProtected` (9,093 of 9,093 looks, none telling).
---
---Example `heroData:mirror_shield()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.mirror_shield`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
---@return table|nil
function __HeroData.mirror_shield(self) end

---Looks up a modifier by name in the current hero’s effect table.
---
---**In-game check:** differs in some looks. Closest to the modifier `NPC.GetModifier` gives for the name (7,308 of 7,415 looks, 7,308 of 7,415 telling).
---
---In about one look in fifty it gave nothing where `NPC.GetModifier` found the modifier, or another one. In the match with Undying the other one was the longest of his Decay buffs, see `modifier_duration`. When it happened in the older looks is not known. It differed on five days up to 28 December, and agreed in all 87 looks of the demo game since. Use instead: `NPC.GetModifier`.
---
---Example `heroData:modifier(name)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.modifier`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return userdata|nil
function __HeroData.modifier(self, name) end

---Clamps remaining modifier duration to 0–999 seconds. Returns zero when the effect is absent.
---
---**In-game check:** differs in some looks. Closest to `Modifier.GetDieTime` minus the game time, held between 0 and 999 (7,379 of 7,415 looks, 1,533 of 1,556 telling).
---
---When several modifiers have the same name, it gives the time of the longest one, and `NPC.GetModifier` gives the first: 34.3 against 14.8 for an Undying with more than one buff of his own Decay (`modifier_undying_decay_buff`). Every miss of 26 December was that. `helpers.modifier_duration` went by the first one. It differed on five days up to 28 December, and agreed in all 87 looks of the demo game since, 1 of them telling.
---
---Example `heroData:modifier_duration(name)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.modifier_duration`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return number
function __HeroData.modifier_duration(self, name) end

---Calculates movement speed with options to skip movement checks and river adjustments.
---
---**In-game check:** differs in some looks. Closest to `NPC.GetMoveSpeed` while the unit runs, 0 while it stands (9,055 of 9,099 looks, 4,503 of 4,524 telling). With `disable_move_check`: `NPC.GetMoveSpeed` (9,030 of 9,098 looks, 9,030 of 9,098 telling).
---
---It gives 0 while the hero stands still, unless `disable_move_check` is `true`. Where it differs it is the lower number, in the matches with an Invoker often exactly half: 170 against 340, 150 against 300, 120.3 against 240.7. In the match with Beastmaster it was 165 less where it was written out, 190 against 355 and 136.75 against 301.75. Why is not known. See `helpers.get_move_speed`. It differed on six days up to 28 December, and agreed in all 1,576 looks since, 1,216 of them telling. Use instead: `NPC.GetMoveSpeed`.
---
---Example `heroData:movespeed(disable_move_check, ignore_river)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.movespeed`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param disable_move_check? any
---@param ignore_river? boolean
---@return number
function __HeroData.movespeed(self, disable_move_check, ignore_river) end

---Divides distance by projectile speed and adds time to turn toward the destination.
---
---**In-game check:** differs in some looks. Closest to distance / projectile speed + `NPC.GetTimeToFacePosition` (1,931 of 2,506 looks, 1,929 of 2,504 telling).
---
---The flight and the turn of your hero. It was that number in every look up to 23 December. Since 24 December the turn in it comes in whole ticks of 1/30 second: 0.100 for 0.127, 0.067 for 0.053 and for 0.079, 0.034 for 0.017. So the misses are small and go both ways. `helpers.projectile_travel_time` gave 0.15 seconds more.
---
---Example `heroData:projectile_travel_time(distance, target_pos, projectile_speed)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.projectile_travel_time`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param distance number
---@param target_pos Vector
---@param projectile_speed number
---@return number
function __HeroData.projectile_travel_time(self, distance, target_pos, projectile_speed) end

---Estimates remaining root duration with an optional immunity check.
---
---**In-game check:** differs in some looks. Closest to the time left of the state ROOTED (9,070 of 9,095 looks, 133 of 158 telling).
---
---As `helpers.root_duration` it goes by the modifier. In the two matches against a Bex it missed 22 of 25 roots, and each one that was written out was her Cosmic Horrors (`modifier_bex_cosmic_horrors_rooted`). In the others it was right in nearly every look at your own rooted hero. It said 0 for Treant Protector's Leech Seed (`modifier_treant_leech_seed_slow`), and twice under Naga Siren's Song of the Siren (`modifier_naga_siren_song_of_the_siren`), which roots, stuns and makes invulnerable at once. It differed on three days up to 28 December, and agreed in all 788 looks since, 5 of them telling. Use instead: `NPC.GetStatesDuration` with ROOTED.
---
---Example `heroData:root_duration(disable_bkb_check)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.root_duration`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param disable_bkb_check? any
---@return number
function __HeroData.root_duration(self, disable_bkb_check) end

---Checks for the current unit’s Aghanim’s Shard upgrade.
---
---**In-game check:** right. Same as `NPC.HasShard` (9,099 of 9,099 looks, 1,014 telling).
---
---Example `heroData:shard()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.shard`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __HeroData.shard(self) end

---Estimates the remaining silence duration.
---
---**In-game check:** differs in some looks. Closest to the time left of the state SILENCED (8,926 of 9,095 looks, 99 of 228 telling).
---
---It knows a silence that is nothing else, and it leaves out most that come as a part of something bigger. So it missed about two of three looks at your own silenced hero. Known by name are a hex (`modifier_hexxed`, `modifier_lion_voodoo`), the Duel of an enemy Legion Commander (`modifier_legion_commander_duel`), a fear (`modifier_dark_willow_debuff_fear`, `modifier_lone_druid_savage_roar`, `modifier_ringmaster_tame_the_beasts_fear`), Ringmaster's box (`modifier_ringmaster_the_box_buff`), the pull of his Wheel of Wonder (`modifier_ringmaster_wheel_mesmerize_pull`) and that of Aether Remnant (`modifier_void_spirit_aether_remnant_pull`). As Legion Commander it missed all 17 looks. `is_silenced` was right in all of them. For a silence that belongs to a place it knows more than the state: in Riki's Smoke Screen (`modifier_riki_smoke_screen`) and in Disruptor's Static Storm (`modifier_disruptor_static_storm`) it gave the time the field has left, where `NPC.GetStatesDuration` said 0, because the game renews that effect without an end. It differed on six days up to 28 December, and agreed in all 87 looks of the demo game since, 5 of them telling. Use instead: `NPC.GetStatesDuration` with SILENCED.
---
---Example `heroData:silence_duration()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.silence_duration`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return number
function __HeroData.silence_duration(self) end

---Calculates remaining stun duration through the shared helper. The only_stun flag limits the states
---considered.
---
---**In-game check:** differs in some looks. Closest to the longest time left of STUNNED and HEXED, 0 while invulnerable (8,722 of 8,778 looks, 307 of 336 telling).
---
---As the helper of the same name it says 0 while the hero is invulnerable, such as in Invoker's Tornado, and it did so for a stun inside Ringmaster's box (`modifier_ringmaster_the_box_buff`) too. It did not know the stun of a push (`modifier_knockback`), of Spirit Breaker's Greater Bash (`modifier_spiritbreaker_greater_bash_knockback`), of a neutral creep (`modifier_frogmen_arm_of_the_deep_stun`) and of Roshan's grab (`modifier_roshan_grab`). For some holds it knows more than the state, because the game sets no stun for them and your hero can not act all the same: a fear (`modifier_dark_willow_debuff_fear`, `modifier_lone_druid_savage_roar`), the pull of Void Spirit's Aether Remnant and that of Ringmaster's Wheel of Wonder. It also has the time of Tiny's Toss (`modifier_tiny_toss`) and of a Chronosphere, where the documented call says 0, and 999 for Marci's grapple, whose end it does not know. Four looks fit neither: it gave a time although the hero was invulnerable, three times as Queen of Pain in the middle of Bex's Engorge and once for a hex inside Invoker's Tornado. It differed on five days up to 28 December, and agreed in all 87 looks of the demo game since, 18 of them telling. Use instead: `NPC.GetStatesDuration` with STUNNED and HEXED.
---
---Example `heroData:stun_duration(only_stun)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.stun_duration`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param only_stun? any
---@return number
function __HeroData.stun_duration(self, only_stun) end

---Checks a talent by number and caches positive results. Returns false during Morphling Replicate.
---
---**In-game check:** right: whether the talent at that place is learned, 19,688 of 19,688.
---
---The places run from 1 to 8, two for each level: 1 and 2 are the talents of level 10, 7 and 8 those of level 25.
---
---Example `heroData:talent(talent_number)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.talent`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param talent_number any
---@return boolean
function __HeroData.talent(self, talent_number) end

---Estimates the remaining taunt duration.
---
---**In-game check:** differs in some looks. Closest to the longest time left of TAUNTED and of the unit's own Duel (5,457 of 5,457 looks, 53 telling).
---
---Right in every look in which Axe's Berserker's Call or the taunt of Huskar's Life Break held the hero, and in the 14 looks of 26 December in the Duel of an enemy Legion Commander. The 15 that differ are Legion Commander in her own Duel: it gives the time the Duel has left, and the game sets no taunt on the one who started it. Use instead: `NPC.GetStatesDuration` with TAUNTED.
---
---Example `heroData:taunt_duration()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.taunt_duration`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@return number
function __HeroData.taunt_duration(self) end

---Returns turn time and angle to the target through NPC.TimeToFace using the requested turn mode.
---
---**In-game check:** agrees so far, not proven. Same as `NPC.GetTimeToFace` (9,093 of 9,093 looks, none telling).
---
---The match probe asked your own hero's record about that same hero, so 0 was all it could say. The standalone probe asked about two enemies on 27 December and got 0.100 and 0.133 seconds, whole ticks of 1/30 second like the other turn times since the 24th. Nothing could judge them: the documented `NPC.GetTimeToFace` it was held against said 0 in every look of every log. Use instead: `NPC.GetTimeToFacePosition(me, Entity.GetAbsOrigin(target))`.
---
---Example `heroData:time_to_face(target, type_)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.time_to_face`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param target any
---@param type_? any
---@return number
function __HeroData.time_to_face(self, target, type_) end

---Estimates remaining airborne time with an optional immunity check.
---
---**In-game check:** right. Same as the longest time left of Eul's Scepter, Wind Waker, Invoker's Tornado and Brewmaster's Storm Cyclone (7,416 of 7,416 looks, 18 telling).
---
---Example `heroData:tornado_duration(disable_bkb_check)`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.tornado_duration`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
---@param disable_bkb_check? any
---@return number
function __HeroData.tornado_duration(self, disable_bkb_check) end

---Refreshes mana, health, position and player data at most once per curtime value.
---
---**In-game check:** answers.
---
---The library calls it for `my_hero` by itself.
---
---Example `heroData:update()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.update`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
function __HeroData.update(self) end

---Refreshes the separate pos_draw value from current entity coordinates.
---
---**In-game check:** right: `pos_draw` was the place of the unit afterwards.
---
---Example `heroData:update_draw()`.
---Observed as `LIB_HEROES_DATA.my_hero.<metatable>.update_draw`.
---@param self __HeroData Receiver supplied automatically by the colon call syntax.
function __HeroData.update_draw(self) end
