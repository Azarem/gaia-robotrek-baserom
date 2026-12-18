# Systems

Route facts below are from Karsanow v2.06b unless a script line is cited. The robot-parameter text is from `string_tables/shared.csv`.

## Controls

Default buttons can be changed from the game with Select, Left, Left, A.

| Input | Effect |
| --- | --- |
| A | Talk, search the tile in front of you, open doors and capsules, confirm menus. Searching is how hidden books and money are found. Most tiles do nothing. |
| B, held | Dash on the field. In battle, holding B is described as making the robot recharge faster. The author found enemies seemed to hit harder while it was held, and treated that as a defense trade. |
| Select on the world map | View mode. The map scrolls and there is no combat. You cannot save on the world map. |
| Select in the inventory | Rearranges items. The author disliked the result. |
| Select in battle | Switches to the next robot. |
| L, R, X in battle | Fire the attack bound to that button, skipping the Attack menu. |

You cannot save on the first moment of a new area. Move once, or press B to clear the location name, then save. Some entrances (the river is the example) start a fight immediately, so save before entering.

## What the hero carries

The hero's equipped item is used with Y in the field. Important unique tools, which cannot all be invented:

| Item | Role |
| --- | --- |
| Transceiver | Given by Nagisa with the first Invention Machine lesson. Saves the game and gives hints. |
| Horn | The Surprise Horn. Makes a noise that moves some guards and, in one cell, a policeman. |
| Drill | Clean + Rusty Drill. Bores some rock piles. The rusty form does nothing until that combine. |
| Glasses | Chameleon Glasses. One only; the machine will not let you make another, and they cannot be discarded. Reveal invisible enemies, some secret doors, and (from the manual, via the FAQ) capsule contents in battle. |
| Change | Switches the hero between human and mouse. Not invented. Losing it blocks later mouse routes. |
| Relay | Talk to animals while it is equipped. Learned from Flavon. |
| Light | Widens the bright circle while equipped. From Flavon in the well. |
| Cyber Jack | Walk into a blinking terminal to enter that computer. Each terminal is a different destination. |
| Leader's Badge | Worn, it gets you past specific Hacker guards. It does not stop monsters. |
| Key | Several different keys share the name. Equip the key and press A on the matching door. A used key can disappear, so re-equip the Transceiver afterward if you still need to save. |
| Vanish | Turns the hero invisible for a short time. Used to recover the Horn. |
| Weather | Field effect, a combination ingredient, and a battle item (see below). Required once, at the ruined Old House, to meet the man who gives Scrap B. |
| Little Robot | If equipped, it follows the hero in safe areas such as Rococo. |

While the hero is a mouse inside mouse tunnels, equipment cannot be changed. A and Y still work, and movement works. The "you" command does not work in a battle fought as a mouse. Patrolling Hacker guards in the volcano base walk over a mouse and do not send you back. Monsters still chase.

The Portable Invention Machine can reprogram a robot and combine items that are not currently equipped. It will not unequip a part and then combine that part, and it cannot build a new robot. The author notes the build-robot button is present on the portable and does not work.

## Robots

Build robots at an Invention Machine (the middle command on the first lesson). The first robot costs 2000 GP. The 500 GP hidden over the bed plus the 2000 GP from the first reading of the Robot Book leave 500 GP after that build, if nothing else has been spent.

The Robot Book says robot 2 has a strong close attack and robot 3 a strong special attack. The author programmed all three the same way and did not see a large difference.

Each level gives 10 program points. The in-game parameter text:

- **Power** — more damage dealt.
- **Guard** — less damage taken.
- **Speed** — easier to avoid attacks. This is the whole of the script line. A guarantee that matching Speed always hits and always acts first is not in this text and is not in the playthrough.
- **Charge** — the charge bar recovers faster.

The author put equal points in every stat. At inventor level 47, Power, Guard, Speed, and Charge stop at 99, and further points can only go into Energy. Later levels still matter for Energy, for Inventor's Friend volumes through level 80, and for nothing else the author found.

After programming, run maintenance or the new Energy is not applied.

John Stainton reported that the chest graphic changes with the stats. The author only reproduced a Guard effect:

| Guard | Chest |
| --- | --- |
| 0–20 | Flat, two small yellow triangles |
| 21–40 | Horizontal bar |
| 41–60 | A curved, bra-like plate |
| 61–80 | Collar and two small yellow triangles |
| 81–99 | Yellow M / lightning mark |

A robot reduced to junk is out for that battle. If every robot is junk, the game is lost.

## Battle

The hero's facing when a fight starts matters. If a monster hits the hero from behind or from the back-side, that side gets the first attack. Maskers and Berets should not be allowed that opening.

Hand-to-hand weapons (Sword except Sword 4, Axe, Hammer, Punch) only hit a target directly in front of or directly behind the robot, on an adjacent tile. There is no side attack. Shots and other line weapons need the robot facing the target on the same line. Bombs do not care about facing. The author was not sure bombs must share a line. Shots do more damage when the target is closer. Attacking from behind does more damage. On Blacktank the author estimated at least +50 percent.

Guard reduces damage when the equipped weapon cannot reach.

Escape leaves the fight. Smoke can also get you out of a fight that is going badly.

Battle menu, from the FAQ's account of the manual: A opens Attack, Guard, Escape, and the hero's name. Attack then lists the equipped weapons and **Run**. Run is the special-attack menu, not a retreat. Empty programming, or an illegal program, either shows nothing or bounces the cursor. An attack the current equipment or remaining energy cannot pay for is shown in red and cannot be selected.

Weather in battle, reported by P. Foster and not used by the author: A, the hero's name, A, Weather, A. It either throws lightning that does not hit your robot, or rains on everyone except your robot.

Time bonuses, as the author recorded them, plus a note from CronosZ5 that the author passed on: +0.1 Meg if the timer shows 1–10 at the win, +0.2 for 11–19, +0.3 for 20 or more. A win includes the monsters running away. CronosZ5 also said +0.1 Meg per capsule opened during the fight. Early on, these bonuses matter.

The largest single hit the author saw in normal play was 315, a back attack on a Mushroom with Hammer 3 Lv9. A later report from "The Paladin" claimed 999 with one Axe 3 Lv9 hit on the final boss, with no special attack. A three-hit special (LLL or RRR) can pass 900 on that boss. Flashing, color-cycling damage numbers are a critical. The author thought a non-critical special was about 1.5× to 2.5× a normal hit. Those high figures are play reports, not a damage formula.

## Status

| Sign | Effect | What to do |
| --- | --- | --- |
| Rust: skull over the robot, small black skull by Energy | Energy drops during the fight | Finish fast, or use Clean |
| Confuse: skull over the robot, small blue skull by Energy | The author never saw an attack while confused; the robot wanders | Wait |
| Stop | The robot cannot move | Use an attack that does not need movement, and wait |
| Scare | Blocks special attacks | Not given a cure in the playthrough |

## Capsules

Round capsules on the battle map are opened by hitting them with Sword (not Sword 4), Axe, Hammer, or Punch. Celtis, Shot, Laser, and Blade do not open them. Laser passes through a capsule and can hit an enemy behind it. Some other distance weapons also hurt an enemy standing directly behind a capsule. A special that fires on every line, or that hits the whole screen, destroys capsules. Marc Forrester reported that Blow destroys a capsule when adjacent and opens it at range.

Known capsule contents: a small attack (the author wrote "up to 2 damage" when Guard is 64), Rust, a 0.5 Meg bonus, a 1.0 Meg bonus, Equip Level Up (+1 level to every equipped weapon), Big Bomb, and an Energy restore. The bonus only counts if the fight ends before the timer runs out.

Glasses: in battle, choose the hero's name, then Glasses. The manual says this shows capsule contents. The author got an OK or nothing until another button was pressed.

A round capsule that appears on the spot where a monster died can be opened with A. Leave the screen and it is gone. You do not have to open it while other monsters are still nearby. Square-based capsules are one-time chests.

## Special attacks

Each robot can register up to 8. The manual's button letters are R, L, and X, matching the three equipment slots. Energy cost, as a fraction of the bar:

| Buttons | Weapons | Cost |
| --- | --- | --- |
| R or L | Sword, Axe, Hammer, Punch | 1/6 |
| R or L | Shot, Celtis | 1/3 |
| R or L | Blade, Blow | 1/3 |
| R or L | Laser | 1/2 |
| R or L | any Shield | cannot be part of a special |
| X | Bomb | 2/3 |
| X | any Pack | cannot be part of a special |

Anything with two X presses is illegal on energy. The 31 patterns the FAQ lists, before other energy limits:

- R, L, X
- RR, LL
- RL, LR, RX, XR, LX, XL
- RRR, LLL
- RRL, RLR, LRR, RRX, RXR, XRR
- LLR, LRL, RLL, LLX, LXL, XLL
- RLX, RXL, XLR, XRL, LRX, LXR

LLL with a Shot moves across the three lines and fires once on each. One point of damage kills a Mamurana duplicate. RRR with a melee weapon is three swings, and it is what the author used on both Gateau fights.

## Money

Two combines recycle for a profit at an Invention Machine, and both are available at inventor level 1 if you can buy or make the inputs:

- Clean (100) + Smoke (20) = Repair, which recycles for 150. Net +30. Needs 80 GP and two empty personal-item slots to start the loop.
- Smoke + Cure = Big Bomb, which recycles for a 20 GP profit.

The author treated this as unlimited money, slow but enough to fund the second and third robots and any later invent cost. Michael (jdoyle) is the source of the Repair loop.

Giving the 5000 GP from the volcano money room to Kotetsu is required. If you spend it first, he takes whatever you have left and is not satisfied with zero. Recycle something so you are not at zero, then talk to him again. "The Paladin" reported the line for a short payment.

## Inventory pressure

The author filled the inventory with Cure, Clean, and Repair and had to throw some away. Big Bomb and Vanish were never required for a fight in that playthrough. Weather is required for Scrap B and for the South Isle drought, and it is a combination input. See [scraps.md](scraps.md) and [03-south-isle-and-volcano.md](03-south-isle-and-volcano.md).

One Empty Pack is a placed treasure (Rococo tunnel, Drill then Change). Do not recycle it and do not turn it into a Quick Pack if you still want Hammer 2, unless you have another source. Confirmed alternate: equip a Quick Pack, let that robot take fatal damage, and the pack revives it to full Energy and leaves an Empty Pack (Jason Richards, confirmed by the author). Solar Pack, from the level-70 book on Kirara, also combines with Scrap 6 into Hammer 2. Empty Pack drops from Masker or Biolion are reports the author did not confirm.
