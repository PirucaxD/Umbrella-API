# The environment of a user script

Your script does not run in plain Lua, and it does not see everything UCZone's own scripts see. This is what our probes found from inside,
in every game between 18 and 28 December 2026.

## The language is Lua 5.5

`_VERSION` said "Lua 5.5" in the game. If you test your files outside the game, compile them with 5.5 too. It is stricter in one place
that bites: the variable of a `for` loop is read only.

What is not there:

| Missing | What to do |
| --- | --- |
| `load`, `loadstring`, `loadfile`, `dofile` | no code from text or files. `require` works |
| `rawget`, `rawset`, `rawequal` | read the field normally, or go through `pairs`, and compare with `==` |
| `coroutine` | keep the state in a table and go on in the next update |

`getmetatable`, `setmetatable`, `select`, `tonumber`, `debug`, `io`, `os`, `package`, `utf8` and `collectgarbage` are there.

`table` has nineteen additions that begin with a capital letter: `All`, `Any`, `Copy`, `CopyShallow`, `Diff`, `Filter`, `Find`, `IsEmpty`,
`Keys`, `KvSwap`, `Length`, `Map`, `Merge`, `MergeHm`, `RemoveElement`, `Reverse`, `Sorted`, `Sum`, `Values`. `math` still has `atan2` and
`pow`. Most of the other additions to these libraries that you find in the definitions are not there for your script.

## Which libraries you reach

You can not list the globals, there is no way to the table that holds them. You can only ask for a name. Nearly every library of the
framework answers. These did not: `LIB_DODGES_TABLE`, `DODGER_SLEEPS`, `Dodger_API`, `LoadedMenus` and `color_filled`.

Classes are another matter. `__HeroData`, `LaneCreep` or `__AbilityData` are no globals. You get at their methods through an object, and
the object comes from a call: [first calls](first-calls.md).

## A name can come later

Check a name at the moment you use it, not once when your script loads:

- 44 functions of the creep records and 5 of the wave groups were missing before the first wave and there afterwards.
- 47 settings functions of Arc Warden's script were in the game only when Arc Warden was played.
- After a reload of the scripts the library starts to collect again. The list of hero records was back to one, and the time in fog was
  unknown for two heroes who had been in fog all along.
- Between 18 and 21 December a handful of new names came in. On 24 December two new builds came out. With the first one 148 functions were gone
  from the tables and 35 were new, with the second one 16 more were gone and 76 new: [when the framework changes](when-the-framework-changes.md).

```lua
local npc = XHelpers and XHelpers.XNPC
if npc and npc.IsDisabled and npc:IsDisabled(enemy) then
    -- go on
end
```

For anything that is not a plain reader, put the call into `pcall` as well. An error inside the library then costs you one answer and
not your whole script.

## Two callbacks, one field, two spellings

The documented callbacks for projectiles do not agree on a name. `OnProjectile` sends the speed as `moveSpeed`. `OnProjectileLoc` sends it
as `movespeed`. Read both and the bug never happens:

```lua
local speed = data.moveSpeed or data.movespeed
```

## Where the lines go

`Log.Write` goes to `debug.log` in the folder UCZone is installed in. The file starts again with every start of Dota, so copy it before
you start the game a second time. Several matches in one session end up in the same file.
