# Motor Starter Add-on

Starts and stops a motor that already has a push-button starter, from a web page, by LoRa radio. The starter you have stays in charge of the power: our unit only works two bought relays in its control circuit, and it never carries mains voltage. You can print and build the unit yourself. A qualified electrician does everything in the starter.

![Cutaway of the unit on a wall above the starter, with its battery, control board and two cables](docs/images/cutaway.png)

![Top and bottom of the circuit board](docs/images/pcb.png)

![The board with the radio boards on it](docs/images/pcb_assembled.png)

> [!NOTE]
> This is an open-source prototype, shared for you to build, learn from and improve. The programs are tested on a computer, and trying them on real boards is the next step. Please review the design for your own needs and use it at your own discretion. If you build one, we'd love to hear how it goes.
>
> **This product works with mains power or safety. Have a qualified person check it before use, and don't rely on it as your only protection.**

> [!CAUTION]
> - **A motor that starts by itself can kill.** Only for motors where nobody can reach a moving part: guards closed, and a sign "This motor can start at any time without warning".
> - **Never for** cranes, hoists, lifts, presses, saws, mixers, conveyors, or any machine that people reach into, and never in explosive areas.
> - **A stop by radio is not an emergency stop.** Radio can fail. The red button, the emergency stop and the isolator at the motor have to work without this unit, and do in the wiring below.
> - **Before anybody touches the motor or the pump: isolator off, locked, and proved dead.** The selector on Off is not enough.
> - **Starters carry 230 to 415 V.** The work inside is for a licensed electrician.

## Who it is for

Farms, housing societies, water works, factories and commercial buildings with pumps, fans, blowers or compressors that somebody walks to only to press a button. It fits any motor whose starter has a contactor and a green and a red button (a "DOL" starter), because it uses that starter and knows nothing about the motor's size. Star-delta and reversing starters, soft starters and drives get their own versions.

## What it does

- **Starts and stops from the [LoRa Receiver's](https://github.com/boodskap/lora-receiver) web page** on your Wi-Fi, or with a wireless button.
- **From anywhere through [Boodskap](https://boodskap.io)**, an IoT platform, if you [switch that on](https://github.com/boodskap/lora-receiver#from-boodskap-from-anywhere) for this motor on the receiver's page. It is off at first. Orders over LoRaWAN are not possible yet.
- **By itself, if you set a rule** on the receiver's page, such as "start when the tank is low".
- **Tells the truth about the motor.** "Running" comes from the contactor's own contact, never from the order. A clamp measures the current.
- **Fails towards off.** The motor can run only while a "permit" relay is held. If the program hangs, the supply goes or a wire to that relay breaks, it lets go.
- **Stays off after a power cut** or a restart, until somebody starts it again.
- **Protects the motor from the page:** rest between starts, most starts in a day, longest run, off when a pump seems to run dry, off when the receiver is not heard for 15 minutes.
- **Respects the red button.** After somebody pressed it, or the overload relay tripped, or the motor did not start or stop as told, the page can't start the motor until somebody has turned the selector at the motor away from Remote and back.
- **Has a Local / Off / Remote selector at the motor.** On Local the two buttons work as they always did and the unit is out of the circuit.
- **Refuses strangers.** Each unit makes its own secret key. A recorded or delayed start order does nothing.

```mermaid
flowchart LR
  W[Receiver's web page] -- start, stop --> R[LoRa receiver]
  R -- LoRa --> U[Motor control unit, 24 V]
  U -- permit and start relays --> S[The starter you have]
  S --> M[Motor]
  S -- contactor, overload, phases, current --> U
```

## How it fits together

![Exploded view of the unit with every printed part and board named](docs/images/exploded.png)

The pictures are drawn from the 3D model. The starter and the supply stand for whatever you have. The board is simplified, and the magnetic contacts, screws and most wires are not drawn. The case is 84 × 121 × 24 mm. Its words stand upright when it hangs with its cables downward.

## Parts and cost

About **₹5,000** for the unit and **₹4,000 to ₹6,000** for the electrician's parts, before delivery and work. Prices were on Indian shops' pages in December 2026, and those marked "est." are our estimates. The home receiver is separate and costs about ₹3,100. One receiver serves all your units and sensors.

**The unit**

| Part | About ₹ |
|---|---|
| Seeed XIAO nRF52840 with Wio-SX1262 radio and antenna, sold as a kit ([Robocraze](https://robocraze.com/products/seeed-studio-xiao-nrf52840-module-wio-sx1262-kit-for-meshtastic)) | 1,519 |
| Recom R-78HB5.0-0.5L converter, 9 to 72 V in, 5 V out (DigiKey India) | 1,423 |
| MCP23S17-E/SO port expander ([ElectronicsComp](https://www.electronicscomp.com/mcp23s17-e-so-microchip-i-o-expander-16-bit-serial-spi-18-v-55-v-soic-28-pins), ₹177 + GST) | 209 |
| All other small parts of the [parts list](hardware/pcb/fabrication/motor_control_unit_parts_list.csv), with the two screw terminals | 450 (est.) |
| Circuit board, four layers, your share of a small order | 350 (est.) |
| SCT-013-030 current clamp, 30 A / 1 V ([ElectronicsComp](https://electronicscomp.com/sct-013-030-30a-non-invasive-ac-current-sensor-clamp-sensor), ₹375 + GST). For more than 30 A choose a bigger one **with a 1 V output** and change `CLAMP_AMPS_PER_VOLT` | 443 |
| LiPo cell 103450, 3.7 V 1800 mAh, with protection board, **at most 50.5 mm long with that board**: measure it, and never press a longer one in ([Probots](https://probots.co.in/3-7v-1800mah-lipo-battery-103450-open-ended.html)) | 339 |
| TP4056 charger board, USB-C, with protection: B+, B−, OUT+ and OUT− pads ([Robocraze](https://robocraze.com/products/tp4056-battery-charger-c-type-module-with-protection-1)). Or our own [board with a temperature sensor](https://github.com/boodskap/lora-receiver/tree/main/hardware/battery-pack-pcb), which nobody has made or tested yet | 18 |
| Magnetic spring contact pair, 2-pin ([Probots](https://probots.co.in/2p-magnetic-spring-loaded-pogo-pin-male-female-connector-socket-2-54-mm-pitch-dip.html)) | 149 |
| Screws: 4 pan head M2 × 5 (board), 4 pan head M2.5 × 10 (cable bars), 3 pan head M2.5 × 8 (pack's cover), 4 countersunk M2.5 × 8 (lid), 4 pan head wall screws 4 mm thick, with plugs | 50 (est.) |
| About 100 g of PETG or ASA filament | 110 (est.) |

> **The battery cell's length:** ask the shop for it or measure it before you buy several: many are 51 to 54 mm and do not fit. Never press, bend or fold a cell to make it fit. If yours is longer, take type 103048 (48 x 30 x 10 mm, about 1500 mAh) or 103040 (40 x 30 x 10 mm, 1200 mAh), also with a protection board. The battery then lasts about a sixth or a third less.

**In the starter's panel, bought and fitted by the electrician**

| Part | What to ask for | About ₹ |
|---|---|---|
| S1, selector | 22 mm, three positions that stay, left - 0 - right, with **four** normally open contact blocks: one that closes at the left, three at the right. One of the three carries 24 V, so its circuit needs protective separation from the others. Label it LOCAL, OFF, REMOTE | 700 (est.) |
| K1, permit relay | 24 V DC coil of at most 40 mA, **two** changeover poles, contacts rated for the control voltage and the contactor's coil (see below), **reinforced insulation (protective separation) between coil and contacts**, with socket | 500 (est.) |
| K2, start relay | the same, one pole is enough | 500 (est.) |
| K3, "overload is healthy" relay | **coil for the control voltage**, such as 230 V AC, reinforced insulation between coil and contacts, one changeover pole that also switches 24 V DC at 5 mA well (gold-plated or bifurcated contacts) | 500 (est.) |
| Extra auxiliary contact on the contactor | normally open, rated for 24 V DC at 5 mA, with protective separation from the mains contacts beside it | 200 (est.) |
| 24 V DC supply | certified, isolated output (SELV), DIN rail, **0.3 to 1 A**, such as Mean Well HDR-15-24 ([DigiKey India](https://www.digikey.in/en/products/filter/industrial-din-rail-power-supplies/1064), ₹1,110 before tax), with its own small breaker. Fed **between the isolator and the contactor, never from before the isolator**, so that the isolator makes the whole panel dead. It feeds only this unit, and its minus is not joined to earth. A bigger supply that the panel has already is often earthed, so don't use that | 1,310 |
| PH, phase-failure and phase-sequence relay, for three-phase motors | normally open contact, closed while the phases are good. If your panel has one, use its free contact | 1,500 (est.) |
| Control fuse, if the starter has none | no bigger than the data sheets of K1, K2, S1, the overload relay and the buttons allow for their contacts, often 2 to 6 A. After a short, a contact behind a bigger fuse can stay welded | 100 (est.) |
| Suppressor across the contactor's coil | the one that the contactor's maker sells for it, if it has none | 150 (est.) |
| Eight-core cable, 6 to 6.5 mm thick outside, 0.2 mm² or more per core, and a two-core cable of the same thickness | at most 10 m | 400 (est.) |

**Do K1 and K2 suit your contactor?** Compare the contactor coil's pull-in and holding power (VA, in its data sheet) with the relay's rating **for AC-15**, not with its "10 A". Big contactors take many hundreds of VA at pull-in. If the relay is too small, its contact can weld, and then a stop by radio does nothing. Use a small contactor between them.

**If the control circuit is 415 V** (the contactor's coil is between two phases), ordinary plug-in relays are not enough: most end at 250 V. The electrician then adds a control transformer to 230 V and changes the coil. **One side of the transformer's 230 V winding is joined to earth: the side where the coils of KM and K3 end.** The fuse and all contacts go into the other side. Otherwise two faults to earth can bridge the red button. Don't leave out the transformer and use bigger relays: with a coil between two phases, one wire that touches earthed metal can keep the contactor in, and then only the isolator stops the motor. The unit can feed two coils of at most 40 mA each (about 1 W).

## Printing

> [!TIP]
> Measure the spring contacts, the charger board, the battery cell and your cables before you print. If yours differ, change `contact_l`, `contact_w` and `cable_d` in [`case.part.txt`](hardware/source/case.part.txt) and `board_l` in [`pack.part.txt`](hardware/source/pack.part.txt). A cable that is too thin for the bar needs a layer of heat-shrink tube.

Use PETG or ASA and 0.2 mm layers. Do not use PLA, because the charger gets warm and the latch bends often. The files already lie the right way up. Nothing needs supports.

| File in [`hardware/stl`](hardware/stl) | Copies | Walls | Infill |
|---|---|---|---|
| `case.stl` | 1 | **6** | **50%** |
| `lid.stl` | 1 | 4 | 30% |
| `pack_shell.stl` | 1 | 4 | 30% |
| `pack_cover.stl` | 1 | 4 | 60% |
| `cable_bar.stl` | 2 | 4 | 100% |

[`motor_control_unit_plate.3mf`](hardware/motor_control_unit_plate.3mf) holds the parts together, and [`motor_control_unit.step`](hardware/motor_control_unit.step) is for changing them in a CAD program.

**In a computer simulation** at 40 °C, a case printed like this and held by all four wall screws carried these brief loads:

| Load | How many times over |
|---|---|
| 60 N (6 kg) pull on the panel cable | 3.4 |
| 60 N pull on the supply cable | 4.9 |
| 50 N tug at either cable, away from the wall | 2.1 |
| 20 N pull on the lid | 11 |

These are estimates and not physical tests. The tug away from the wall is the weak one, so clip the cables to the wall close to the case. Print the battery pack first and try its latch, because its release was calculated and not tried.

## Wiring

![Wiring diagram: the 24 V side of the unit, and the starter's control circuit with the new selector and relays](docs/images/wiring.png)

There is also a [PDF to print](docs/wiring_diagram.pdf). Contact numbers are the usual ones. Follow those on your parts.

**Terminal PANEL, 24 V only**

| Terminal | Goes to | Closed or on means |
|---|---|---|
| 24 | **plus:** the A1 side of both coils, and one side of the contacts below. Both 24 terminals are the same. **Take it only from here.** The contacts numbered 24 on S1 and K1 carry mains | |
| P | coil of K1, A2 side | the motor may run |
| S | coil of K2, A2 side. A relay or socket with a diode or light works only this way round | start, for under a second |
| R | S1, a contact that closes on Remote | orders are allowed |
| M | contactor KM, free normally open contact | the contactor is in |
| T | K3, normally open contact | overload relay healthy, control voltage there |
| V | PH, contact that is closed while the phases are good. **No such relay: a bridge to 24, both ends in the unit's own terminal** | supply is good |
| A, B | the two wires of the current clamp, either way round, in a lead **of its own**. No clamp: a bridge from A to B | |

**In the control circuit** (mains voltage), from the overload relay to the contactor's coil:

1. K3's coil goes behind the overload relay's normally closed contact 95-96, to the other side of the control supply.
2. The emergency stop and the red button stay in front of everything else.
3. Then the path splits. **S1 Local** leads straight to the green button. **S1 Remote** (contact 23-24) leads through pole 1 of K1 to the same point.
4. The holding contact of the contactor stays across the green button.
5. K2 has a path of its own: **a second Remote contact of S1 (33-34), then pole 2 of K1, then K2,** to the contactor's coil. So a stuck K2 alone can't start the motor, and neither can both relays on Local. Don't save that second contact by joining it to the first one: on Local, current would then run backwards through pole 1.

### Why it is wired like this

- Every contact that the unit reads is closed when things are good, so a broken wire looks like a fault and stops the motor.
- The permit relay is held by two transistors in series. Each needs its input to change 500 times a second, which only a working program does. The relay should let go within about a second of a hang, by calculation.
- With the selector on Local, the paths through both relays are open, so the unit is meant to have no say. The test on the table proves it.
- The clamp's lead stays out of the panel cable. A short from P to a clamp wire could hold K1.
- The battery feeds only the radio, so that a power cut is reported. It can't hold a relay.

## What can still go wrong

| What happens | What the design does |
|---|---|
| The unit loses power, hangs or restarts | K1 lets go and the motor stops. It stays off |
| The unit's radio part stands still, while the rest works on | No order would get through any more, so K1 lets go within about a minute and the motor stops |
| The wire at P touches the supply's minus | It is like a stuck K1: **a stop by radio does nothing.** At S, it is like a stuck K2. That is why the supply's minus must not be joined to earth, or a chafed wire on the panel's metal does the same |
| The receiver or the radio fails | The motor stops after `link_loss_min`, 15 minutes at first |
| Somebody presses the red button and switches the isolator off within 2 seconds | It looks like a power cut. When the power is back, the motor stays off, but the page can start it. **So lock the isolator, and turn the selector to Off before you go near the motor** |
| The motor takes far more current than the clamp is made for | `current` shows too little, but `running` still notices it. Use a bigger clamp |
| Somebody presses the red button and the page says Start | Refused until the selector was turned away from Remote and back. A press while the motor is off can't be seen |
| A short dip in the mains drops the contactor, or K3 even while the motor is off | The unit can take it for the red button, and then somebody has to go there |
| Power cut and return | Stays off. The unit reports the cut from its battery |
| Overload relay trips and resets itself | Stays off until the selector was turned away from Remote for a second, **with the overload relay already reset**. Set the overload relay to **manual** reset all the same |
| The 24 V wire to all the panel's contacts is loose | K1 lets go and stays off. What was locked stays locked, because the selector only counts while T and V are closed |
| **Only the wire at R is loose** | K1 lets go too. But the unit takes that for the selector, so after a second it releases a lock. **Have a panel that stops now and then for no reason looked at, with the isolator locked** |
| **K2 sticks** | The red button stops the motor, but if you let go at once it can run again for up to a second, until K1 has let go. Then it stays off. **Hold the red button for 2 seconds, and turn the selector to Off.** Nothing reports a stuck K2, so test it once a year (below) |
| **K1's contact sticks** | **A stop by radio does nothing, and the green button can start the motor on Remote.** The unit reports `not_obeyed`. The red button, the selector and the isolator still work, and after them the page can't start the motor until the selector was turned away from Remote and back |
| **The Local contact of the selector sticks** | **Neither the selector nor a stop by radio stops the motor, and the green button starts it in every position.** The red button, the emergency stop and the isolator still work. The unit reports `not_obeyed` when a stop fails. Test it once a year (below) |
| **The green button or the contactor's holding contact sticks** | **On Local the motor starts by itself:** when somebody turns the selector to Local, when the red button is let go, and when the power comes back. On Remote it starts only with an order, but there it can run again for up to a second after a short tap on the red button. Test it once a year (below) |
| **A control wire behind the red button touches a live wire** | **The motor can start by itself, and in the worst place only the isolator stops it.** The red button, the emergency stop, the overload relay and the selector may do nothing any more. Lock the isolator until the wire is repaired. **Lead all wires behind the red button apart from those that are always live.** The tests of the red button, when fitting and later, show it |
| **The contactor itself sticks** | **Nothing but the isolator or breaker stops the motor.** The unit reports `not_obeyed`. It does that only after a stop from the page or by itself, with the selector left on Remote. If the motor runs on after the red button or on Off, no alarm comes. **Lock the isolator until the contactor has been changed: when it is switched on again, the motor runs at once.** If only one of its poles sticks, the contact at M can open all the same, and the unit knows it only from the clamp. **So fit the clamp, on a wire that a stuck pole would feed, and check the motor there when in doubt** |
| The wire at M breaks while the motor runs | The unit stops it, and reports `not_obeyed` if the clamp still sees current |
| Somebody holds the red button, or has latched the emergency stop, while the page says Start | Nothing starts. The unit reports `not_obeyed`, and refuses further starts until the selector was turned away from Remote and back |
| Somebody turns the selector to Remote while the page has no order | Nothing starts |

## Circuit board

The pictures of the board are [at the top of this page](#motor-starter-add-on).

This product needs its circuit board. The permit circuit is too important for a perfboard version, so we don't give one.

> [!IMPORTANT]
> This board has been designed and checked on a computer only. Nobody has made or tested one. Have someone qualified review it before you order it.

**Try its shape on paper first.** Print the [paper template](hardware/pcb/fabrication/motor_control_unit_paper_template.pdf) on A4 at 100 % ("Actual size"), check its rulers, stick it on card, cut it out and lay it in the printed case. It shows the outline, the screw holes and the height, not the circuit.

| In [`hardware/pcb`](hardware/pcb) | For |
|---|---|
| `motor_control_unit.kicad_pro`, `.kicad_sch`, `.kicad_pcb` | Changing the board in KiCad 9 |
| [`motor_control_unit_gerbers.zip`](hardware/pcb/fabrication/motor_control_unit_gerbers.zip) | The board maker. Order **4 layers**, 1.6 mm, lead-free finish |
| [`motor_control_unit_parts_list.csv`](hardware/pcb/fabrication/motor_control_unit_parts_list.csv), [`motor_control_unit_placement.csv`](hardware/pcb/fabrication/motor_control_unit_placement.csv) | Having the small parts fitted. Choose the shop's part numbers yourself, and check each part's direction in the maker's preview |
| [`motor_control_unit_schematic.pdf`](hardware/pcb/fabrication/motor_control_unit_schematic.pdf), [`motor_control_unit_assembly_drawing.pdf`](hardware/pcb/fabrication/motor_control_unit_assembly_drawing.pdf) | Building and reviewing. The drawing has every part's name. Some did not fit on the board itself |

**Assembly:**

1. Have the board maker solder the small parts, or do it yourself with the assembly drawing. Then solder the converter, the capacitor (mind its plus), the terminals and the plugs.
2. Solder a short stiff wire to each BAT pad under the XIAO, standing straight down. Plus and minus are marked on the XIAO and on the board. Put the XIAO on with these wires through the two inner holes. Check that they touch nothing else, solder the 14 pins and then the two wires, and cut them short.
3. Solder two rows of 7 pins for the radio board. Plug it on **face down, with its button at the end marked BUTTON**. The wrong way round puts the supply on the wrong pins. Never plug it straight onto the XIAO here. Fit the antenna.
4. Check with a meter that BAT+ and GND, 3V3 and GND, 5V and GND, and SUPPLY + and − are not joined.
5. Give it power from USB first, without the lithium cell and with nothing on the terminals. Load the program. Take USB off.
6. Cut all soldered pins under the board to 2 mm or less. Lay the board on the case's four posts and hold it with four **M2 × 5 mm** screws. Longer ones can come through the floor.
7. Check the pack's polarity with a meter, and plug it in.

The computer found no part of the board in the way in the case. The heights of the radio board's socket (8.5 mm) and pins are our estimates, and leave little room under the lid, so measure a kit before you order boards.

The EXTENSION pins are for the later products of this family. Leave them free.

## Loading the firmware

> [!WARNING]
> Never connect the XIAO to a computer while wires are on the terminals SUPPLY or PANEL. For an update of a unit that is fitted, the electrician locks the isolator off, and undoes and insulates them. **Fit the antenna before you power the radio.**

1. In the Arduino IDE's Preferences, add this board address: `https://files.seeedstudio.com/arduino/package_seeeduino_boards_index.json`
2. In Boards Manager, install **Seeed nRF52 Boards**. In Library Manager, install **RadioLib 8.0.0**.
3. Open `firmware/motor_starter_addon`, choose **Seeed XIAO nRF52840**, and upload. If the port does not appear, press the reset button twice quickly.
4. Open the Serial Monitor with line ending "New Line" and type `key`. It shows the unit's number and its own secret key. Write both down and keep the key to yourself: **whoever has it can start the motor.**

You don't change `LINK_KEY` for this product. It isn't used.

## Putting it together

Finish all the soldering before the LiPo cell goes in, and **never cut or solder on the board while the pack is plugged in.**

1. Glue the spring half of the contacts into the case's tower, with its wires led out through the opening, and crimp the BATTERY plug on.
2. Keep the four wall screw holes free: two are beside the board, and two are under the pack. Lay the antenna flat along a side wall.
3. Wire the pack: first OUT+ and OUT− to the flat half of the contacts, and the cell last, red to B+ and black to B−. Keep the cell's bare wires apart all the time, do not solder onto the cell itself, and if its plug has to go, change **one wire at a time**.
4. **Before you glue the pack's contacts, check with a meter that plus meets plus, and that the magnets attract.** Let this half find its place on the other one, and then glue it. Screw on the pack's cover.

## Testing it on the table

**Do this before any electrician comes.** You need the 24 V supply, two 24 V relays as K1 and K2, and four switches from 24 to R, M, T and V. No mains. Bridge A to B if the clamp is not on them. Feed all four switches by **one** wire from 24, because one test takes it out.

**Two rules, or the tests prove nothing.** Press Start only when the rest is over, a minute after the last stop: before that, every unit refuses. And read the reason on the page: a locked unit says "It was stopped at the motor, or its protection tripped", and nothing else counts as a lock.

**Whenever K1 lets go, open M at once,** as a contactor would, unless the table says otherwise. "Drop K1" means within a second. If M opens later than 2 seconds after the stop, the unit asks for a turn of the selector (R open for 2 seconds) before the next start.

| Do this | It should |
|---|---|
| Close R, T and V, and open M. Press the XIAO's reset button, wait until the page hears the unit, and press Start within the first minute | refuse: the motor has to rest for a minute after the unit starts |
| Press Start after a minute | pull K1, then K2 for under a second. If you don't close M within 5 seconds, K1 lets go, the page shows `not_obeyed`, and it refuses a new start until you have opened R for 2 seconds |
| Start again, close M, press Stop, but leave M closed for 10 seconds. Then open it | drop K1, show `not_obeyed` after 5 seconds, and refuse a start after the rest until you have opened R for 2 seconds |
| Start again after the rest, and close M | keep K1 and report `running` |
| Press Stop | drop K1. Open M |
| While it runs, open R or V, one at a time | drop K1 each time and stay off when you close it again |
| While it runs, open M **and leave it open** (the red button). In a second run, open T and right after it M (a trip) | drop K1, and refuse a start after the rest until you have closed T again and then opened R for 2 seconds |
| Lock it like that again. With M open, take out the one wire that feeds the four switches for 5 seconds, and put it back (a loose 24 V wire) | still refuse a start until you have opened R alone for 2 seconds |
| While it runs, pull the 24 V | drop K1, and report `mains_on` = 0 from the battery |
| While it runs, switch the receiver off | drop K1 after 15 minutes. Set `link_loss_min` to 3 for this test, and back again |
| While it runs, press the XIAO's reset button | drop K1 within about a second, and stay off |

**If any of these fails, do not connect it to a motor.**

## Fitting it

**Choose the place first.** A dry indoor wall within 10 m of the starter, below 40 °C and out of the sun, because of the lithium cell. Not inside a metal cabinet, because no radio gets out. In a pump house with spray, put it in a bigger plastic box with a gasket.

1. The electrician opens the isolator, locks it and proves the starter dead. In a pump's box, the capacitors are discharged too.
2. Screw the case to the wall with **all four** screws, cables downward. Lay both cables in their grooves, and screw a cable bar down on each until it can't be pulled through. The clamp's thin lead comes in through the small hole between them. A cable tie through the tunnel under it holds it.
3. Fit S1, K1, K2 and K3 in the starter or in a closed enclosure beside it, and wire them as in the diagram. Keep the 24 V wires apart from the mains wires, in their own sleeve or duct.
4. Check with the relays' and the contacts' data sheets that mains and 24 V have protective separation inside each. Put the clamp round **one** wire to the motor with undamaged insulation, after the overload relay, and lead its thin wires away from all mains terminals, in a sleeve made for the mains voltage. Never round a whole cable.
5. Put the warning sign on the motor and the starter.
6. **Still isolated: take the motor's wires off and insulate their ends.** Then close the panel, switch on, and try the control circuit on Local, Off and Remote: green, red, overload relay's test button, emergency stop, start and stop from the page. The green button must do nothing on Off, and nothing on Remote while the page has not started the motor. **On Local, press red and let go: the contactor must stay out until green is pressed.** A meter, with the power still locked off, shows the same: with the selector on Off, the green button's two terminals are open until it is pressed. **Before each of these tests the contactor has to be in.** On Remote, after the red button, the emergency stop or the overload relay, wait 3 seconds, turn the selector to Off for 2 seconds and back, and wait for the rest before you start again. **The last test needs a bridge from R to 24. Isolate, lock and prove dead before you put it in, and again before you take it out. It goes into the unit's own terminal PANEL, never into the panel: the contacts numbered 24 there carry mains.** With the selector on Local and the rest over, press Start on the page: K1 and K2 pull, K2 lets go within a second and K1 after about 5, and the contactor must not pull. If the relays don't pull, the test doesn't count. Take the bridge out. **Still isolated and locked, put the motor's wires back.** Switch on, start it for a moment on Local, and check which way it turns.
7. On Remote with the motor running, press the red button. The motor has to stop, and stay off when you let go. Then wait 3 seconds, turn the selector to Off for 2 seconds and back to Remote, and start again from the page after the rest, because the second test proves nothing on a motor that is already off. Press the overload relay's test button: the motor has to stop, and the page has to show **`tripped`**. Reset it, **and then** turn the selector to Off for 2 seconds and back.

**Once a year:** repeat step 7. With the motor stopped, press the green button with the selector on Off, and then on Remote: the motor must not start. Turn the selector to Local, press the red button and let go: the motor must stay off until green is pressed. Then stop the motor by the page, isolate, lock off and prove dead. With a meter, K1's contacts 11-14 and 21-24 and K2's contact 11-14 must be open. Never measure this with only the 24 V off: mains is still there.

## Setting it up

1. Open the [receiver's](https://github.com/boodskap/lora-receiver) page. Under **Add a motor unit**, enter the unit's number and key. Do that at the receiver, and not over a network you share with others.
2. Give it a name that nobody can mistake, such as "Borewell pump, north field".
3. Fill in the settings. The motor's maker says how often it may start and how long it has to rest.

| Name | First value | Meaning |
|---|---|---|
| `period_s` | 60 | Time between reports. A change is told at once |
| `rest_s` | 60 | Least rest between a stop and the next start, in seconds. Submersible pumps often need several minutes |
| `most_starts` | 50 | Most starts in 24 hours |
| `link_loss_min` | 15 | Off after this many minutes without the receiver. **At least 3 times `period_s`**, or it stops by itself with the receiver there. 0 keeps it running: only for a motor that does no harm when it runs on |
| `proof_s` | 5 | The contactor has to follow within this time |
| `max_run_min` | 60 | The longest run, in minutes |
| `normal_ma` | 0 | The motor's usual current in mA, read from `current` while it works properly. 0 switches the check for running dry off |
| `dry_percent` | 60 | Below this share of `normal_ma` for 10 seconds, it takes the pump for dry and stops it |

> [!CAUTION]
> **Orders from Boodskap and automatic rules start a motor that nobody is looking at.** Put the warning sign up first. Anybody who can use your Board can start the motor, so be careful whom you invite. A tank that is filled by a rule needs an overflow. Use a `LINK_KEY` of your own in the receiver and the tank's sensor before you set a rule. The stop on a Board works only if you allowed it, and only while the internet does.

### What it reports

| Name | Meaning |
|---|---|
| `running` | the contactor is in, or the clamp sees more than about 1 A although the contact says off. After a stop it turns to 0 only when that current is gone too. **Missing while `mains_on` is 0**, or while the 24 V wire to the contacts is loose, because the unit can't see the contactor without its 24 V |
| `remote_allowed` | the selector is on Remote |
| `tripped` | the overload relay has tripped, or the control voltage is missing. A pressed emergency stop shows as `running` = 0 only |
| `supply_fault` | phase lost or in the wrong order |
| `not_obeyed` | the motor did not start or stop as told. It stays on until somebody has been there: after a stop that failed, until the selector was turned away from Remote and back, and after a start that failed, until the next start that is accepted. **Send an electrician** |
| `running_dry` | stopped because the current was far too low |
| `refused` | why the last start was refused, as a [number](https://github.com/boodskap/lora-receiver/blob/main/protocol/PROTOCOL.md#orders-to-motor-units) |
| `sensor_fault` | the unit can't read its inputs, or the clamp's wire is broken although `normal_ma` is set. Without `normal_ma`, a missing `current` tells the same |
| `current`, `run_time`, `starts_24h` | amperes in one wire, minutes of this or the last run, starts in the last 24 hours |
| `mains_on` | the unit's 24 V supply is there |

**`running` = 0 does not mean that the motor is safe to touch.**

With a LoRaWAN gateway the unit can report, but it takes no orders there. The change to it restarts the unit, so a running motor stops. Use the home receiver. [`lorawan/payload_formatter.js`](lorawan/payload_formatter.js) is for the reports.

## Its battery

It is there to report a power cut. With the supply connected, the XIAO keeps a full pack full, but charges with only about 50 mA. **To charge it the first time,** press the button at the pack's end, lift that end out, and plug a USB-C charger into the pack. It takes two to three hours. The unit listens all the time, so without its supply a full pack lasts a week or so by our estimate, not months.

> [!WARNING]
> - Charge where you can see it, on a hard surface, at room temperature. The charger gets warm, so keep its slots open.
> - Do not carry a loose pack with keys or coins. Its contacts are live.
> - Do not use a swollen, dented or unprotected cell. A cell that is kept full for years in a warm room can swell, so look at it once a year.
> - Some of these charger boards do not charge from a USB-C to USB-C cable. A USB-A to USB-C cable works.

## Limits and cautions

- **The unit protects nothing by itself.** Overload relay, fuses or breaker, earth connection, earth-leakage protection and phase relay do their work without it. The check for running dry and the time limits are extras.
- **The stop order needs radio.** The receiver repeats it for a minute. If there is no answer, go there.
- **A motor that is started by hand on Local** runs without any of the unit's limits.
- **The rest time, the count of starts and the memory of the red button** begin again after the unit itself restarts, for example without its battery.
- `RESET_AT_MOTOR` in [`config.h`](firmware/motor_starter_addon/config.h) keeps the page from starting after the red button, a trip, or a start or stop that was not obeyed. Leave it on.
- **Privacy.** Orders and reports are signed, so they can't be forged without the key, but they are not encrypted.
- **Radio rules.** The home link uses 865.4 MHz, in India's licence-exempt 865 to 868 MHz band. Other countries have other rules.

## Packaging

![The open box from above, with the motor control unit and its parts in their thermocol pockets](docs/images/packaging_open.png)

A snug cardboard box, 220 x 195 x 75 mm inside, with pockets cut from flat thermocol (EPS) sheets. [`packaging`](packaging) has the cutting files, full-size paper patterns and a packing guide, with notes on sending the battery. It is a design: nothing has been cut or drop-tested yet.

## To make this a product

This is a proof of concept. A company that takes it further should at least do this:

**Test what is only calculated**
- Hold and release times of the permit circuit at 0 to 60 °C, with every single part opened and shorted, one at a time.
- Thousands of starts with real contactors, relays and motors from 0.5 to 15 HP, and radio range beside running motors and drives.
- Surges, bursts and induced voltage on 10 m of panel cable, and swapped or shorted wires at every terminal.
- Heat in the closed case, and pull on the cables with a scale after weeks at 40 °C.

**Improve**
- Two permit relays with forced-guided contacts that are checked against each other before each start.
- One certified radio module on the board, signed updates by radio, and keys in a secure element.
- A DIN rail housing with an outside antenna, plug-in terminals, and a supply on board from a certified module.
- A record of who started what, and a second confirmation for starts from far away.

**Ask a test lab about**
- A risk assessment for the machine (ISO 12100) and its control circuit (IEC 60204-1). Whether a remote start is allowed at all depends on the machine.
- Control gear and electronic equipment: IEC 60947-5-1, IEC 62368-1 or IEC 61010-1, and electromagnetic compatibility for industry (IEC 61000-6-2 and -6-4).
- India's quality control orders for switchgear and machinery, which have changed several times. Ask BIS for today's state.
- The lithium cell: IEC 62133-2, with BIS registration in India, and UN 38.3 for transport.
- Equipment type approval of the radio by India's WPC, and the rules of every other country of sale.

This list comes from general knowledge of such products. It is a start for that talk, and not a statement of which rules apply.

## In this repository

| Folder | What is in it |
|---|---|
| [`firmware/motor_starter_addon`](firmware/motor_starter_addon) | The program. `motor_logic.h` decides when the motor may run, `panel.h` reads the board. `sensor_node.h`, `sensor_link.h`, `order_node.h`, `order_link.h` and `own_key.h` are shared and come from the [receiver's repository](https://github.com/boodskap/lora-receiver) |
| [`lorawan`](lorawan) | Payload formatter for The Things Stack and ChirpStack |
| [`hardware`](hardware) | STL, 3MF and STEP files, the source of the 3D model in `source`, and the circuit board in `pcb` |
| [`docs`](docs) | Wiring diagram and pictures |
| [`tests`](tests) | Checks that need no hardware: `tests/run.sh` |
| [`packaging`](packaging) | Cardboard box and thermocol insert: cutting files, paper patterns and the packing guide |

## License

[MIT](LICENSE). The program uses [RadioLib](https://github.com/jgromes/RadioLib), which has an MIT license too.
