# How it was tested

The whole study rests on one simple trick: ask two people the same question at the same moment.

UCZone has a documented API (`NPC`, `Ability`, `Entity` and so on) and a framework on top of it that nobody documents. Many
functions of the framework answer a question the documented API can answer too, only with more work. So a small script asks both in
the same update of the game and writes down whether they agree. Do that a few thousand times over real matches and you know which
functions you can trust.

## The probes

A probe is a script whose only job is to ask and to write to `debug.log`. There are five. They are not part of this repository, but what
they do is easy to copy.

| Probe | What it does | Gives orders? | Runs in |
| --- | --- | --- | --- |
| `fw_probe.lua` | Looks whether each of the 2,603 names is there, and in a demo game calls 399 reviewed readers to see what comes back | no | any game |
| `fw_truth.lua` | The match probe. Puts the framework's answer next to the documented API's, all game long | no | any game |
| `fw_first.lua` | Makes the framework's first calls, the ones that create an object, and reads what came back | no | demo game only |
| `fw_solo.lua` | Asks the target selector. With its second button it lets the framework's orb walker play for ten seconds | only the second button | demo game only |
| `fw_all.lua` | The everything probe. Asks or listens to every function no other probe had called, and brings in the heroes, creeps and items it needs for that | yes, on five of its buttons | demo game only |

None of them writes a file or reads private values such as account ids. The first four cast nothing and change nothing in the framework. The
fifth does both, which is why it asks first whether this is a demo game.

## What a probe may call

The match probe runs while somebody plays, so it may ask and nothing else. That sounds easy until you sit in front of 2,603 names without
their code. All there is to go by is the name, the arguments and a line of description.

After eleven games 207 functions were left that sound as if they only read or calculate, that a hero script could use, and that had never
answered in a game. For version 1.4 of the match probe we went through them one by one, with these questions:

1. **What is the verb?** Something that gets, checks or calculates may be asked. Something that builds, clears, resets, loads or updates
   stays out, whatever its name says: `KV_LIB:GetKV` loads a file when it does not have it yet. The same goes for a function that runs
   code of somebody else on the way. 13 functions stayed out for this, two of them only because we could not rule it out.
2. **Do we know what goes in?** If an argument is `any` or `table` and nothing says what it should hold, an error proves nothing about the
   function. 20 stayed out for this.
3. **Is it the inner part of something else?** Then ask the outer one. That was one function.
4. **What if it breaks?** An error is an answer like any other, so every call is made in a way that catches it. A function that raised
   twelve errors and never answered is left alone for the rest of the game.
5. **Could the answer be about a person?** Of players and scripts the probe writes how many there are, and nothing else.

That left 173 functions, and those the match probe asks. The other 34 had to wait for [the last probe](#the-everything-probe).

The first match of 23 December was the first one with that version. 171 of the 173 were called, and 166 of them gave an answer. The five others
stopped with an error each time, and an error is worth reading. `attempt to index a number value (local 'velocity')` says that a speed can not
be a plain number there, it has to be something with fields.

So version 1.5 asks them again in the form the errors point to: the speed as a vector, the items by their names, the names of the spells in a
list. It played its first match on the afternoon of the same day, and three of the five answered. Of the other two one wants one argument more,
which its new error says, and one stops inside the library whatever we hand it.

It also puts 13 readings of our own right. When a function "differs", the first thing to doubt is what you held it against, and reading
the misses one by one showed that some of them were ours. Nine of the 13 fit now. Of the other four one is worth a look:
`LIB_DAMAGE_PREDICTION.mitigate_damage` still differs from the multiplier of the documented API, and in 74 of 75 looks we wrote out there was
something on the target that the multiplier leaves out, a shield, Ursa's Enrage or the block of Pudge's Flesh Heap. There it is the function
that seems to know more than our ruler.

Version 1.6 is from the evening of that day and played its first match on 24 December. It asks for the damage of a spell a second time, in the
moment the cast begins, because after the hit those it has killed are gone and do not count any more. The answer was not the one we had hoped for:
for the two spells of its first hero the earlier number is [the weaker one](damage.md). It counts how many units stand near the target. It asks
`mitigate_damage` right after every hit, and in its first six matches the hits took the side of the function: where it and the multiplier say
different things, 102 of 109 did what the function says and none what the multiplier alone says. In the five matches after that it was 58 of 76,
and nine of the others showed us [something new about Infused Raindrops](damage.md). (Beastmaster's Wild Axes are not in that count, they have [a
story of their own](damage.md#your-own-spells).) And when a hero comes back out of the fog, it writes down how far he is from the place the
framework had for him. Half of those who were gone for less than three seconds stood more than 338 units away from it, and half of those gone for
more than ten more than 965. So the place is the last one anybody saw and no forecast.

It is also the first version that makes something in the game: an obstacle map, about once a minute, to see how paths go around units. The
documented call for it is `GridNav.CreateNpcMap`, and what you make there you have to give back with `GridNav.ReleaseNpcMap`. So the probe frees
the map in the same update, also when a call in between fails, and the tests look for a map that was left behind. In the twenty-one games with
that version it made 504 and freed 504. They showed why so many of the framework's paths had come back empty: a hero blocks the place he stands
on, so a path to him needs a map without him.

## The everything probe

After twenty-five matches 1,659 functions had still never been called. Some of them build something, some change a record, and hundreds are the rule
of one single spell and say nothing while that spell is not in the game. A match is no place for such questions. A demo game is, because nobody
loses anything there when an answer goes wrong. So the fifth probe asked for all of them in three demo games on 28 December. A few of its tricks are
worth borrowing:

- **A record that takes notes.** Hand a function a table of your own whose `__index` writes down every name it is asked for, and the function tells you
  itself which fields it wants. The definitions often say `any` for such a parameter. For 409 functions they now say which fields are read or written.
- **A listener in between.** Many functions are only ever called by the library itself. For the length of a run the probe puts a function of its own in
  their place, which calls the old one, notes what went in and what came out, and returns exactly that. Afterwards the old one goes back, and the
  tests look for one that was forgotten.
- **Somebody to ask about.** The rule for Ember Spirit's Flame Guard wants an Ember Spirit. The buttons of the demo menu send messages, and a script can
  send the same ones: they bring in a hero, give him all his levels, the Scepter and the Shard, and take him out again. So 112 heroes came and went,
  eight at a time.
- **The number first, the answer second.** For 356 questions the right number was written down from the values of the spell, before a log with the
  answer was read. A number you work out while the answer lies next to it proves little.
- **The real hits as the judge.** In fourteen fights the probe asked twice a second what damage is coming at our hero, and every hit that did come was
  held against [the last forecast before it](damage.md#what-is-coming-at-a-unit). In eight more it asked four times a second, for our hero, for a
  friend and for the enemy, and gave them barriers in every second one.

Before a version of it goes into a game it has to pass twenty made-up ones, with a made-up library that answers what the definitions say.
That proves nothing about the real library, but it shows that the probe asks, writes and cleans up as it should. 1,462 of the 1,659 answered
or ran. 23 only raised errors, and for the rest the check has the reason.

## The games

Thirty-nine games in twenty-eight logs, played between 18 and 28 December 2026: twenty-seven matches (fourteen with Arc Warden, three with
Queen of Pain, one each with Nyx Assassin, Zeus, Outworld Destroyer, Sniper, Grimstroke, Legion Commander, Ancient Apparition, Undying,
Beastmaster and Viper) and twelve demo games (Lion ten times, Bex and Arc Warden once each).

## What makes a verdict

A **look** is one moment in which the probe asked the function and worked out the expected value from the documented API. Most looks
are boring: nobody is stunned, the answer is no, and the documented API says no too. A function that always says no would pass that
test. So we count the **telling** looks on their own, the ones where there was something to report.

- **right**: the same answer in every look, with telling looks among them, or the known result for a case we made up
  (the distance from (0, 0, 0) to (3, 4, 12) is 13).
- **right with a limit**: a difference that is rare twice over (at most 2 percent of all looks, and at most 5 percent of the telling
  ones), or a condition that the note names. For example a getter whose numbers are good, but whose 0 proves nothing.
- **differs**: it disagrees too often for that. This is not always a fault. Some functions know more than the documented call, some measure
  something else. The note says which. Once a later version of the probe knows the rule behind a difference, the check shows the rule and
  how often it held since then. When all the misses are old and the games since then had none, the line says that too. The verdict stays in
  both cases, because an old game can not be asked again.
- **agrees so far**: it never disagreed, but nothing telling came up, or too little to call it proven. Our own hero never carried a Mirror
  Shield, so what `my_hero:mirror_shield()` says is open.
- **answers**: it works, and we have nothing to hold the answer against.
- **runs**: it is made to do something and not to say something. It came back without an error, and where we could see what it did, the
  check says so.
- **raises an error**: we called it, and all or most of the calls ended in an error. That says something about our arguments, not about the
  function. The note has the words of the error, because they are the best description of the argument there is. When the probe has learned to
  ask in a better way and the newest log holds more answers than errors, the old errors do not count any more.
- **not called**: the name is in the game and that is all we know. The check says why nobody called it.
- **not found**: a script like yours did not find the name.

And one mark that is no verdict: **Not there since 24 December.** The function was in every game up to a day and in none since. Its verdict stands
for the games before, and whether you can still call it is [a question of its own](when-the-framework-changes.md).

For most functions the probe tried several readings. "Is this unit disabled" could mean stunned, or stunned or hexed, or something wider.
The check shows the reading that fits. When two readings agreed in every single look, it names both, because then the games did not tell
them apart.

Not every answer has a twin in the documented API. The game rolls the damage of an attack, so for the next one the API only knows the least and
the most. All we can check is that the answer lies between the two. And some things only the framework can say: a creep wave found by its
number should be the wave you get when you ask for one of its creeps. Version 1.4 of the probe asks both kinds. They are worth having, and
they prove less, so the best such a function can get is right with a limit.

## What this can not show

- **Twenty-seven matches are few.** A hero, an item or a state that did not come up is not tested. The demo games brought in every hero,
  but for a moment each.
- **The documented API is our ruler.** Where that is wrong, we are wrong in the same way, and once we were. `NPC.GetTimeToFace` says 0 for
  every unit and every angle. `my_hero:time_to_face` said 0 as well, so the two agreed, and we explained it with a hero who looked the right
  way each time. For three days our own notes even told people to use the documented one. On 27 December the framework's function had a time
  to report and the ruler still said 0. Then we looked at its neighbour in the same logs: `NPC.GetTimeToFacePosition` had a time in nearly
  nine looks of ten. The tool that writes the checks knows that call now, and as long as it has said nothing but 0 in all logs it does not
  get to judge.
- **A right answer today is not a promise.** The framework is changed by its authors whenever they need to. On 24 December 111
  functions of the definitions were gone from one match to the next and 16 more the same evening, and the ones that say how long a turn takes
  answered by another rule. More on that: [when the framework changes](when-the-framework-changes.md).
- **"Not called" says nothing bad.** About a quarter of these functions belong to a menu that exists only in a game as Arc Warden, and
  another quarter is called by the library alone, which did not do it while we listened. One more quarter we left alone on purpose: whatever
  asks the web, reads the data of an account, opens a program, writes a file or acts on other players. The check says which it is.

## The lesson, if you want to do this yourself

This is the part I would keep even if every number in here were outdated tomorrow. When you build on code you can not read:

1. Find a second source for the same fact, and compare the two in the same moment. Comparing with your memory of the game does not
   count.
2. Count the cases that could have gone wrong, not the cases.
3. Write down raw lines first and judge later, with a tool. We judged the same logs again and again as our questions got better.
4. Test the tool that judges. Every tool that reads our logs has tests, and those tests are tested too: we plant faults into the readers and
   look whether the tests notice.
5. Say what you do not know. A table that only shows what works is an advertisement.
