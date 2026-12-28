# How these functions did in real games

The files of this repository say what a function is called and what it takes. This folder says what happened when somebody called it. Between 18 December
and 28 December 2026 a few small scripts of [PirucaxD](https://github.com/PirucaxD) asked 2,147 of the 2,603 functions in 39 games, 27 matches
and 12 demo games, and held the answers against the documented API in the same update of the game. [How it was tested](how-it-was-tested.md) tells the
whole story.

## Reading the check of a function

Hover over a function in your editor and you find a paragraph like this one, from `XHelpers.XNPC.IsDisabled`:

> **In-game check:** right. Same as stunned, hexed, nightmared, taunted or feared (98,902 of 98,902 looks, 7,335 telling).

A **look** is one moment in which the function and the documented API were asked the same thing. The **telling** looks are the ones with something to
report. A function that always says no agrees in all the others, so the telling ones are those that count. Often a few lines of advice follow: when
the answer can be trusted, what a 0 or a nil means, and what to use instead.

| Verdict | What it means | Functions |
| --- | --- | --- |
| right | the same answer as the documented API, as a case with a known result, or as the values and hits of the game, every time | 714 |
| right with a limit | right in most looks, or right under a condition that the check names | 62 |
| differs | it disagrees too often for that. Not always a fault: some functions know more than the documented call | 154 |
| agrees so far, not proven | it never disagreed, but too little came up that could tell | 110 |
| answers | it works, and there is nothing documented to hold the answer against | 750 |
| runs | it does something and gives nothing back. It went through without an error | 332 |
| raises an error | our calls ended in an error, and the check has its words | 25 |
| not called | the name is in the game, and the check says why nobody called it | 173 |
| not found in the game | a script like yours does not get it, and the check says why | 283 |

Two more marks:

- **Not there since 24 December.** UCZone took 127 of these functions out that day. The check tells how they did before. What to write in their place:
  [without the helpers](without-the-helpers.md).
- **Correction:** the description of the function says something the game does not do.

## The guides

Begin with the first one. After that each of them stands on its own.

| Guide | What it is about |
| --- | --- |
| [First calls](first-calls.md) | what has to be called once before other functions have something to say |
| [Damage](damage.md) | what a spell will do to somebody, what is about to hit a unit, and how good the framework's numbers for both are |
| [States and how long they last](states-and-durations.md) | is he stunned, and for how long: what to ask, and where a 0 does not mean free |
| [Target, lock and orb walker](target-lock-orbwalk.md) | the three things every hero script needs, with the calls that do them |
| [Game data by name](game-data.md) | every value of every spell, item, unit and hero by its name, also for what is not in the match |
| [The environment of a user script](script-environment.md) | which Lua it is, what is missing in it, which libraries a script reaches and when |
| [Without the helpers](without-the-helpers.md) | what to write in place of the helpers that went on 24 December, one by one |
| [When the framework changes](when-the-framework-changes.md) | what happened on 24 December, how you notice such a day, and how a script gets over it |
| [How it was tested](how-it-was-tested.md) | how to find out whether you can trust code you can not read |
| [When a getter says 0](when-a-getter-says-0.md) | the spells and items for which a reader such as `GetRadius` says 0 although they have the value, with the key to read instead |

## How long this holds

The framework changes without a word. These checks are from the builds between 18 and 24 December, and until the 28th nothing changed any more. One day it
will. [When the framework changes](when-the-framework-changes.md) shows how you notice that, and how to write a script that keeps running.
