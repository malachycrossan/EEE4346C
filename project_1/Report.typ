#let coverpage(title: str, author, class, due_date: datetime, last_modified: datetime) = [
  #align(center, [
  #v(6em)
  #text(14pt, weight: "bold", title)
  #v(2em)
  #text(12pt, style: "italic", author.join(" & "))
  #v(1em)
  #text(style: "italic", class)
  #v(1em)
  #text(style: "italic")[Department of Electrical and Computer Engineering \
  College of Engineering and Computer Science \
  University of Central Florida]
  #v(1em)
  #grid(
    columns: 2,
    gutter: 8pt,
    "Due Date:", due_date.display(),
    "Last modified:", last_modified.display(),
  )
])
#pagebreak()
]

#set text(font: "Liberation Sans", size: 10pt)
#set par(justify: false)
#show raw.where(lang: "verilog"): it => rect(text(size: 6.5pt, it), width: 100%, radius: .5em, inset: 1em, fill: luma(97%))
#show raw.where(lang: "python"): it => rect(text(size: 7pt, it), width: 100%, radius: .5em, inset: 1em, fill: luma(97%))
#show raw.where(lang: "text"): it => rect(text(size: 7pt, it), width: 100%, radius: .5em, inset: 1em, fill: luma(97%))
#set math.equation(numbering: "Eq 1")
#set figure(kind: image)
#set heading(numbering: "1.1")

// Footer with "Page X of Y"
#show: page.with(
  footer: align(center)[#context[
    Page #counter(page).display() of #counter(page).final().first()
  ]],
)

#let author = (
  "<YOUR NAME HERE>",
  )
#let class = "EEL 4346C: Hardware Security and Trusted Circuit Design"
#let title = "Project 1: Hardware Trojan Design in an AES Crypto-System"
#let description = ""
#set document(author: author, title: title, description: description)

#coverpage(
  title: title,
  author,
  class,
  due_date: datetime(year: 2025, month: 9, day: 26),
  last_modified: datetime.today(),
)

#outline()
#pagebreak()

= Goal of the Project

The goal of this project was to build, understand and attack a working AES-128
crypto-system implemented on a Basys-3 FPGA. The project was divided into three
parts that build on one another:

+ *Part 1 — Bring-up.* Set up the reference AES design ("alpha") in Vivado,
  generate the required IP cores, synthesize, implement, program the board and
  verify a known plaintext/ciphertext pair. This establishes a trusted baseline
  and confirms the full keyboard #sym.arrow VGA #sym.arrow AES #sym.arrow UART
  data path works.

+ *Part 2 — Trojan analysis.* Program three pre-written Trojan-infected versions
  of the same design (Trojans I, II and III), trigger each one, and observe how
  the malicious logic changes the system's behavior relative to the trusted
  baseline.

+ *Part 3 — Trojan design.* Using what was learned in Parts 1 and 2, design and
  implement an original hardware Trojan that leaks the secret key, and confirm
  the leak against an independent software AES reference.

The broader objective is to understand what a hardware Trojan is, how a small
change buried in an otherwise-correct RTL design can defeat a cryptographic
system, why these changes are so hard to detect, and what that implies for
trust in a hardware supply chain.

= Method

== Theoretical background

A *hardware Trojan* is a malicious modification of a circuit, inserted at design
or fabrication time, that lies dormant during normal operation and activates
only under a rare *trigger* condition to deliver a *payload*. Because the
trigger is rare, the infected chip passes ordinary functional testing and looks
identical to a clean part; the payload — leaking a key, disabling the device,
or corrupting data — only appears when the attacker wants it to.

The victim in this project is a 128-bit AES encryption core. AES-128 takes a
16-byte plaintext block and a 16-byte key and produces a 16-byte ciphertext
block. In this design the key is not fixed in the bitstream alone — it is
derived at run time from a hard-coded `master_key` and the 8 board switches:

```verilog
wire [127:0] master_key = 128'hfb7915bdf1e5c8b84bb718dd34d733a5;
wire [127:0] key_in = {(key_select_reg[7:0] ^ master_key[127:120]),
                        master_key[119:8],
                       (key_select_reg[7:0] & master_key[7:0])};
```

The top byte of the key is XORed with the switches and the bottom byte is ANDed
with them, so with all switches off the effective key is
`fb7915bdf1e5c8b84bb718dd34d73300`. This detail matters for Part 3: because the
key is a public function of the switches, a Trojan that leaks `key_in` gives up
the entire secret.

Three reference Trojans were studied, each attacking a different point in the
data path (@datapath):

- *Trojan I* watches the keyboard input. When the plaintext begins with the
  phrase "New Haven", a finite-state machine (FSM) asserts a trigger and the
  AES core substitutes the *key* in place of the first block of ciphertext — a
  direct key-leak.
- *Trojan II* is a denial-of-service Trojan tuned to keep its area/power
  footprint small. Its trigger is a normally-undefined key ("F12"); once
  pressed, the keyboard front-end locks and ignores all further input until the
  board is reprogrammed.
- *Trojan III* is a plaintext-substitution Trojan: whenever the word "Moscow"
  appears in the plaintext, a shift-register delay line rewrites it to "Boston"
  before it reaches the AES core, so the ciphertext corresponds to a message the
  user never typed.

== Tools and hardware

- *FPGA board:* Digilent Basys-3 (Xilinx Artix-7, `xc7a35t`), with a PS/2
  keyboard for plaintext entry and a VGA monitor for display.
- *EDA tool:* Xilinx Vivado 2017.4 (WebPACK) for project creation, IP
  generation, synthesis, implementation and bitstream programming.
- *Serial client:* Open Serial Port Monitor (9600 baud, 8 data bits, no parity,
  1 stop bit) to receive the ciphertext over RS-232.
- *Editor / diff:* Visual Studio Code, used in Part 3 to compare the Trojan
  source against the clean source file-by-file.
- *Independent AES reference:* a short Python script (Section 4) using a
  standard AES-ECB library, used to check the leaked key and the observed
  ciphertexts.

== Steps followed

+ Created the reference Vivado project, added the `alpha_staging` source set,
  and generated the four memory IP cores exactly as specified: `fifo_buffer`
  (FIFO Generator), and `fontrom`, `logorom`, `textram` (Block Memory
  Generator, initialized from the provided `.coe` files).
+ Added the `alphatop.xdc` constraints, ran synthesis, implementation and
  bitstream generation, then programmed the board.
+ Verified the trusted baseline by typing `hardwaresecurity` with all switches
  off and checking the ciphertext over UART.
+ For Part 2, duplicated the baseline project three times, replaced the source
  set with `alpha_staging_Tro1/2/3` respectively, rebuilt each bitstream, and
  triggered each Trojan from the keyboard.
+ For Part 3, diffed each Trojan against the clean design to learn the trigger
  FSM and payload-injection patterns, then built an original key-leaking Trojan
  and confirmed the leak.

#figure(
  image("img/datapath.svg", width: 100%),
  caption: [AES crypto-system data path (blue) and where each Trojan attaches
  (red). Trojan I / the original Trojan sit on the keyboard #sym.arrow AES path
  and swap the key into the first output block; Trojan II locks the keyboard
  front-end; Trojan III rewrites bytes in a delay line between the FIFO and
  `pt_exp`.],
)<datapath>

= Experiment / System Setup

== Trusted baseline (Part 1)

The reference design was built for the Artix-7 `xc7a35t` in Vivado 2017.4. After
generating the four IP cores and running the full flow, the placed design used
roughly 1,841 LUTs (8.9%) and 1,489 registers (3.6%) of the part, with 4.5 block
RAMs — comfortably within the device. On the board, the center button resets to
the "Alpha" splash screen, the bottom button arms keyboard entry, the left
button starts encryption, and the right button transmits the ciphertext over
RS-232.

#figure(table(columns: 2, align: (left, left),
  [*Component*], [*Setting / value*],
  [Board / part], [Basys-3, Artix-7 `xc7a35t`],
  [Toolchain], [Vivado 2017.4 WebPACK],
  [IP cores], [`fifo_buffer`, `fontrom`, `logorom`, `textram`],
  [Serial link], [9600 baud, 8N1 (RS-232 over USB)],
  [`master_key`], [`fb7915bdf1e5c8b84bb718dd34d733a5`],
  [Effective key (SW = 0x00)], [`fb7915bdf1e5c8b84bb718dd34d73300`],
), caption: [Baseline system configuration.])<baseline-config>

The baseline was confirmed by typing `hardwaresecurity` with all 8 switches off
and pressing encrypt/transmit. The board returned the expected value from the
lab handout:

```text
Input : hardwaresecurity   (switches = 0x00)
Output: DD E8 51 82 8E D0 D5 D5 C1 C0 F7 5C 81 37 81 5B
```

This exactly matches a software AES-128-ECB encryption of the same plaintext
under `fb7915bdf1e5c8b84bb718dd34d73300`, so the trusted data path
(keyboard #sym.arrow FIFO #sym.arrow `pt_exp` #sym.arrow AES #sym.arrow UART) is
working correctly and forms a reference against which the Trojan behavior can be
compared.

== Trojan builds (Part 2)

Each Trojan was built by duplicating the baseline project and swapping in its
source set. All three targeted `alphatop.v`; Trojans II and III additionally
modified the keyboard/plaintext front-end (`kbtop.v`, `kb2ascii.v`, `pt_exp.v`).
The switches were left at `0x03` for the Trojan tests, giving an effective key
of `f87915bdf1e5c8b84bb718dd34d73301`.

= Experiment Results

== Part 1 — baseline verification

The baseline result above (`DD E8 …81 5B`) matched the handout and the software
reference bit-for-bit. Encryption, UART transmission and the VGA display all
functioned, so the untampered system behaved exactly as expected.

== Part 2 — Trojan behavior

*Trojan I (key leak on "New Haven").* Typing `New Haven` and encrypting caused
the VGA display to echo the plaintext normally (@img1), but the first block
returned over UART was no longer the ciphertext — it was the AES key itself. In
the received/raw-data pane the first bytes came back as the effective key rather
than a valid AES output (@img1-serial), confirming the documented payload: the
first 128-bit output block is replaced by `key_in`.

#figure(
  image("img/Img1.jpg", width: 78%),
  caption: [Part 2, Trojan I: after typing "New Haven" (visible on the VGA
  monitor at left), the serial client shows the leaked key in place of the first
  ciphertext block.],
)<img1>

#figure(
  image("img/Img1-serial.jpg", width: 72%),
  caption: [Raw-data pane for the Trojan I run. The leading bytes are the
  effective key, not a valid AES ciphertext block.],
)<img1-serial>

*Trojan II (F12 lock).* Pressing the F12 key put the keyboard front-end into a
locked state: further keystrokes were ignored and no new plaintext could be
entered or encrypted. Normal operation only returned after reprogramming the
board. This matches the intended denial-of-service payload, and the source diff
shows how it was made cheap — `kbtop.v` ties off the PS/2 transmit path
(`tx_data`, `ps2_write`) to constants so the locked design also uses *less*
logic than the clean one, hiding the Trojan from a simple area/power check.

*Trojan III (Moscow #sym.arrow Boston).* Typing `Moscow equals Boston` and
encrypting showed the original text on the VGA monitor (@img3), but the bytes
handed to the AES core had "Moscow" rewritten to "Boston" by a six-stage
shift-register delay line in `alphatop.v`. The ciphertext on the serial client
(@img3-raw) therefore corresponds to a *different* plaintext than the one the
user typed — a silent integrity attack rather than a confidentiality one.

#figure(
  image("img/Img3.jpg", width: 78%),
  caption: [Part 2, Trojan III: "…equals Boston" is visible on the VGA monitor
  while the serial client receives the ciphertext for the rewritten plaintext.],
)<img3>

#figure(
  image("img/Img3-raw.jpg", width: 72%),
  caption: [Raw-data pane for the Trojan III run.],
)<img3-raw>

The three Trojans neatly illustrate the three classic payload categories, all
built from small edits to the same design:

#figure(table(columns: (auto, auto, 1fr, auto), align: (left, left, left, left),
  [*Trojan*], [*Trigger*], [*Payload / effect*], [*Attack on*],
  [I], [Plaintext "New Haven"], [First ciphertext block replaced by the key], [Confidentiality],
  [II], [Undefined "F12" key], [Keyboard locks until reprogram], [Availability],
  [III], [Word "Moscow" in plaintext], ["Moscow" rewritten to "Boston" before AES], [Integrity],
), caption: [Summary of the three reference Trojans.])<trojan-summary>

*Note on Trojan II synthesis.* One of the duplicated Trojan projects
(`project_1_Tro2`) failed synthesis with
`ERROR: [Synth 8-685] variable 'tro1_trigger' should not be used in output port
connection`, because the trigger signal was connected as a module output port.
The working Trojan-II behavior was obtained after resolving this port
connection; the error is called out here because documenting it was useful for
the Part 3 build.

== Part 3 — original key-leaking Trojan

Building on Trojan I, an original Trojan was implemented that reveals the key on
a chosen trigger phrase. A 10-state FSM in `alphatop.v` watches the ASCII
keyboard stream (`kb_data`) for the trigger, and on match asserts `tro1_trigger`
into the AES core:

```verilog
reg tro1_trigger;
always @(posedge CLK1_top or posedge RST_top) begin: fsm
  ...
  L9_CASE: begin        // trigger phrase fully matched
    tro1_state   <= L9_STATE;
    tro1_trigger <= 1'b1;
  end
  ...
end

aes128_fast u6(.clk(CLK1_top), .reset(RST_top), .mode(1'b1),
               .load(enc_start), .tro1_trigger(tro1_trigger), ...);
```

The payload lives in the AES core's output-assignment process
(`aes128_fast.vhd`): when the trigger is high, the first output block is driven
with `key` instead of the AES result. A `first_block` flag ensures only the
first block is overwritten so later blocks still look like normal ciphertext:

```verilog
if (done_d1 = '1' and done_d2 = '0') then
  if (tro1_trigger = '1' and first_block = '0') then
    data_out    <= key;      -- leak the key
    first_block <= '1';
  else
    data_out    <= (... normal AES round output ...);
  end if;
end if;
```

The leak was confirmed against an independent software AES reference. With the
switches at `0x03` the effective key is `f87915bdf1e5c8b84bb718dd34d73301`. Two
inputs were captured (see the recorded outputs in `Key.txt`):

```text
Input : test          (not the trigger)
Output: 03 46 f3 41 34 e4 85 55 64 08 2e a7 6b 84 83 2f 0d ff ...

Input : Testicles     (contains the trigger)
Output: 03 f8 79 15 bd f1 e5 c8 b8 4b b7 18 dd 34 d7 33 01 ff ...
```

The leading `03` is the switch reading (`0x03`). For the non-trigger input, the
16 bytes after it are the genuine AES-128-ECB ciphertext of `test` (padded)
under the effective key — verified byte-for-byte with the Python reference. For
the trigger input, the 16 bytes after the `03` are exactly
`f8 79 15 bd f1 e5 c8 b8 4b b7 18 dd 34 d7 33 01`, i.e. the effective key
itself. The Trojan therefore leaks the full AES key on demand while behaving
normally otherwise. The verification script and its output are reproduced below.

#figure(raw(lang: "python", read("verify.py")), caption: [Independent AES
reference used to confirm the baseline ciphertext and the Part 3 key leak.])

```text
Part 1  key_in(0x00) = fb7915bdf1e5c8b84bb718dd34d73300
        'hardwaresecurity' -> dd e8 51 82 8e d0 d5 d5 c1 c0 f7 5c 81 37 81 5b
        expected           -> dd e8 51 82 8e d0 d5 d5 c1 c0 f7 5c 81 37 81 5b

SW = 0x03: key_in = f8 79 15 bd f1 e5 c8 b8 4b b7 18 dd 34 d7 33 01
        'test' (not a trigger) -> 46 f3 41 34 e4 85 55 64 08 2e a7 6b 84 83 2f 0d
        observed on UART       -> 46 f3 41 34 e4 85 55 64 08 2e a7 6b 84 83 2f 0d
        trigger phrase, observed -> f8 79 15 bd f1 e5 c8 b8 4b b7 18 dd 34 d7 33 01
        observed == key_in?     -> True
```

== Resource / power notes

The three infected builds stayed close to the baseline in area, which is exactly
why these Trojans are hard to catch by inspection alone:

#figure(table(columns: (1fr, auto, auto, auto), align: (left, center, center, center),
  [*Design*], [*Slice LUTs*], [*Registers*], [*BRAM tiles*],
  [Baseline (clean)], [1841], [1489], [4.5],
  [Trojan I], [1783], [1501], [4.5],
  [Original Trojan (Part 3)], [~1783], [1501], [4.5],
  [Trojan III], [1894], [1554], [4.5],
), caption: [Post-placement utilization on the `xc7a35t` (from
`alphatop_utilization_placed.rpt`). The key-leaking Trojans are actually a hair
*smaller* than the clean design.])<util>

The Vivado power estimates flagged a very high total (a "junction temp
exceeded" warning at #sym.tilde 75--80 W) with an overall *Low* confidence
level. This is an artifact of the report being run without a proper timing
constraint / switching-activity file (the on-board clock constraint is commented
out in `alphatop.xdc`), not a real 75 W board, so the power figures are not
treated as meaningful here.

= Conclusion & Summary

This project produced a working AES-128 crypto-system on the Basys-3, three
analyzed Trojan variants, and an original key-leaking Trojan, all matching the
expected behavior. The baseline ciphertext matched both the handout and an
independent software AES; each reference Trojan triggered and delivered its
documented payload; and the Part 3 Trojan was confirmed to leak the full
effective key on a chosen trigger while otherwise producing correct ciphertext.

The main lesson is how *small and cheap* an effective hardware Trojan can be. A
few dozen lines added to `alphatop.v` (a trigger FSM) plus a one-line change in
the AES core were enough to defeat the confidentiality of the whole cipher, and
the infected design used no more resources than the clean one — in fact slightly
fewer — so an area or power screen would not flag it. The three payload types
also map cleanly onto the three security properties: Trojan I / the original
Trojan break *confidentiality* (key leak), Trojan II breaks *availability*
(lock-up), and Trojan III breaks *integrity* (silent plaintext substitution).

The main challenge was in the tooling rather than the concept: managing four
separate Vivado projects and IP-core regeneration, and debugging a synthesis
error (`Synth 8-685`) caused by driving a trigger through a module output port.
The most useful technique from Part 3 was diffing each Trojan against the clean
source file-by-file in VS Code, which made the trigger/payload structure obvious
and directly informed the original design.

For future work, the natural next step is *detection*: because these Trojans are
invisible to area and power inspection, catching them would require
logic/structural analysis (e.g. looking for rarely-triggered FSMs feeding the
key or output path) or side-channel and functional testing designed to exercise
rare trigger conditions. That asymmetry — trivial to insert, hard to detect — is
the core takeaway of the project.
