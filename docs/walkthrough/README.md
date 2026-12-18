# Robotrek walkthrough

US SNES *Robotrek* (Quintet / Ancient, published by Enix; Japanese title *Slapstick*). The hero never fights. Up to three robots, built and programmed at an Invention Machine, do every battle.

This suite is a route and reference for the baserom. It is not a dump of either source guide.

## Sources

| Source | What it is used for |
| --- | --- |
| [Peter Karsanow, GameFAQs FAQ 5585, v2.06b, 28 September 2002](https://gamefaqs.gamespot.com/snes/588622-robotrek/faqs/5585) | The route, puzzle solutions, combination list, Inventor's Friend locations, scrap locations, weapon numbers, and monster notes. The author played the game through twice and marked several later reports as unverified. Those stay marked that way here. |
| [Pixelguides Robotrek hub](https://pixelguides.org/robotrek/) | Chapter names and a short overview. Its pages say they cover a normal story playthrough, not every invention or secret. |
| `string_tables/` and `us/groups.json` in this repo | Names and the meaning of robot stats, where a line in the ROM settles a disagreement. |

Game Genie and Pro Action Replay codes from the FAQ are not reproduced.

## Where Pixelguides disagrees with the route

Do not follow the Pixelguides chapter-1 page for geography. It sends the kidnapped children through the Forest of Illusion, then the River, then the Cave Mouth, and it puts Meta Crab in a sewer under Rococo before the Old House. The playthrough, and the scene groups in `us/groups.json`, put those places in a different order:

1. Rococo, then the forest and river on the central continent, then the seaside cave. Meta Crab is in the lower cave, after the first trip back to town.
2. The tomb, then the Forest of Illusion, then Prinky's house (the Old House) and the Clock Tower.
3. South Isle and the volcano. Big Eye is here.
4. The Rococo tunnel and the Mayor's house. Papamecha is here. This is the sewer, and it is not the Meta Crab fight.
5. Snow Mountain and the air base, then the blimp.
6. The floating fortress on Quintenix. Bugbug, then Blacktank. The laser sends you to the past.
7. Past Rococo, the past forest, and the past cave. De Rose is here.
8. Choco, with Kirara as an optional library.
9. The space fortress. Bugbug again, then Gateau twice.

Other Pixelguides claims this suite does not treat as fact, because the playthrough or the script says something else:

- Speed at or above the enemy's Speed guarantees a hit and the first action. The robot book in the US script (`string_tables/shared.csv`) says Speed, when raised, lets the robot avoid attacks. It does not state a guarantee or turn order. Power raises damage dealt. Guard lowers damage taken. Charge speeds recovery of the charge bar.
- Meta Crab is the first of eight unique bosses, with 200 hit points. The playthrough's boss list is Meta Crab, Mamurana, Big Eye, Papamecha, Bugbug (twice), Blacktank, De Rose, and Gateau (twice), plus adds. It does not give Meta Crab a hit-point total.
- Big Eye is the only boss that can block, and level 20 is the recommended level. The playthrough beat Big Eye at inventor level 26 and does not make that blocking claim.
- Mamurana is beaten by opening with the Axe and switching to Bombs. The playthrough's reported method is a three-shot special (LLL) with a Shot, because one point of damage removes a duplicate. The doll's name in the US script and in Prinky's third diary is **Mamurana** (blond-haired, tied to the clock). The FAQ also spells the fight "Mamaruna" once; the script name is Mamurana.
- Gateau has about 5200 hit points. The playthrough estimated about 3000 for the first fight (damage counted from 2205 up to an 805-point critical, so the range given is 2205–3010) and about 5000 for the second (at least 4364, finished by an 850-point critical). Both are the author's counts, not scripted totals.

## Scene groups

Names are the keys in `us/groups.json`. Unorganized map ids are not assigned to Choco, Kirara, or the space fortress here, because those scenes are not named in the group file.

| Part | Group keys |
| --- | --- |
| Opening and Rococo | `boot`, `rococo` |
| Father's house, near forest, river, tomb, chicken farm | `central_continent` |
| Seaside cave | `seaside_cave` |
| Harbor and the two small islands | `ocean` |
| Forest of Illusion | `forest_of_illusions` |
| Old House and Clock Tower | `prinkys_mansion` |
| South Isle and the volcano base | `native_village`, `volcano_base` |
| Tunnel and City Hall | `sewers`, `mayors_house` |
| Snow Mountain and the air base | `snow_mountain`, `airbase` |
| Floating fortress on Quintenix | `fortress` |
| The past | `past_rococo`, `past_central_continent`, `past_south_continent` |
| Ending fortress scenes already named | `hacker_fortress` (`crystal_dream`, `crystal_walking`, `tetron_room`, `fortress_escape`, `fortress_destroyed`, `return_to_quintenix`) |

## Documents

| File | Contents |
| --- | --- |
| [systems.md](systems.md) | Controls, battles, status, robots, money, capsules |
| [01-rococo-and-the-cave.md](01-rococo-and-the-cave.md) | Rococo through Meta Crab and the tomb |
| [02-forest-and-old-house.md](02-forest-and-old-house.md) | Forest of Illusion, Prinky's house, Mamurana |
| [03-south-isle-and-volcano.md](03-south-isle-and-volcano.md) | South Isle, the bio lab, Big Eye, Change |
| [04-tunnel-and-mayors-house.md](04-tunnel-and-mayors-house.md) | Jail, the tunnel, Papamecha, the crab at the harbor |
| [05-snow-mountain-and-airbase.md](05-snow-mountain-and-airbase.md) | Snow cave, Leader's Badge, the blimp, side trips |
| [06-quintenix-fortress.md](06-quintenix-fortress.md) | Fortress, Cyber Jack, Bugbug, Blacktank |
| [07-the-past.md](07-the-past.md) | Past Rococo, the ship, De Rose |
| [08-choco-and-kirara.md](08-choco-and-kirara.md) | Spaceship, Choco, Kirara |
| [09-space-fortress.md](09-space-fortress.md) | Space fortress through both Gateau fights |
| [inventing.md](inventing.md) | Inventor's Friend volumes, other recipes, prices |
| [combinations.md](combinations.md) | Rank and level rules, and every listed recipe |
| [equipment.md](equipment.md) | Attack bonuses, shields, boots, packs, battle items |
| [scraps.md](scraps.md) | What each scrap combines with, and where it is found |
| [monsters.md](monsters.md) | Encounter notes and bosses |
| [open-questions.md](open-questions.md) | Items and lines the playthrough could not place |

## How to read a number

Inventor level is the hero's level, raised by Megs from battles. A weapon has a rank (Sword 1, Sword 2) and a level from 1 to 9. "Lv#" in a recipe means the input's level does not change which item comes out. A new robot starts with Sword 1 Lv1, Shot 1 Lv1, Bomb 1 Lv1, and Boots 1.

Prices in parentheses in [equipment.md](equipment.md) are twice the recycle value. Those items are not on the invent list at that cost. Recycle in an R&D pays half the invent price of items that can be invented.

Shop multipliers, from the playthrough: the Crispy Shop in Rococo is the baseline. South Isle (before the drought ends), the mouse shop in the Rococo tunnel, and the Choco shop charge 1.5 times. Past Rococo, and the Crispy Shop after you return from the past if you paid the 5000 GP stock gift, charge half.
