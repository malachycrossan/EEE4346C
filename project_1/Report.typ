#let coverpage(title: str, author, class, due_date: datetime, last_modified: datetime) = [
  #align(center, [
  #v(6em)
  #text(14pt, weight: "bold", title)
  #v(2em)
  #text(12pt, style: "italic", author.join(" & "))
  #v(1em)
  #text(style: "italic", class)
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
  "Malachy Crossan",
  )
#let class = "EEL 4346C: Hardware Security and Trusted Circuit Design"
#let title = "Project 1: Hardware Trojan Design in an AES Crypto-System"
#let description = ""
#set document(author: author, title: title, description: description)

#coverpage(
  title: title,
  author,
  class,
  due_date: datetime(year: 2026, month: 10, day: 3),
  last_modified: datetime.today(),
)

#outline()
#pagebreak()

= Goal of the Project

The goal of this project was to build, understand, and attack an AES-128 crypto-system implemented on a Basys-3 FPGA. The project was divided into three parts that build on one another:

= Method

== Theoretical background

A hardware Trojan is a malicious modification of a circuit that lies dormant during normal operation and activates only under a rare trigger condition it activates. Because the
trigger is rare, the infected chip passes ordinary functional testing.

The target in this project is an AES encryption circuit.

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

Three reference Trojans were studied:

- *Trojan 1* watches the keyboard input. When the plaintext begins with the
  phrase "New Haven" the AES circuit substitutes the *key* in place of the first block of ciphertext.
- *Trojan 2* is a Trojan meant to keep its power small. Its trigger is "F12". Once pressed, the keyboard locks and ignores all further input until the board is reprogrammed.
- *Trojan 3* is a substitution Trojan. Whenever the word "Moscow" appears in the plaintext, it rewrites it to "Boston" before it reaches the AES circuit.

== Tools and hardware

- *FPGA board:* Digilent Basys-3 (Xilinx Artix-7, `xc7a35t`)
- *Xilinx Vivado*
- *Open Serial Port Monitor*
//(9600 baud, 8 data bits, no parity, 1 stop bit) to receive the ciphertext over RS-232.
- *Visual Studio Code*

== Steps followed

+ Created the reference Vivado project, added the `alpha_staging` source set,
  and generated: `fifo_buffer`, `fontrom`, `logorom`, `textram`.
+ Added the `alphatop.xdc` constraints, ran synthesis, implementation and
  bitstream generation, then programmed the board.
+ Verified the trusted baseline by typing `hardwaresecurity` with all switches
  off and checking the ciphertext over UART.
+ For Part 2, duplicated the baseline project three times, replaced the source
  set with `alpha_staging_Tro1/2/3` respectively, rebuilt each bitstream, and
  triggered each Trojan from the keyboard.
+ For Part 3, diffed each Trojan against the original design to learn the trigger, then built an original key-leaking Trojan and confirmed the leak.

= Experiment / System Setup

== Original (Part 1)

The baseline was confirmed by typing `hardwaresecurity` with all 8 switches off
and pressing encrypt/transmit. The board returned the expected value from the
lab handout:

```text
Input : hardwaresecurity   (switches = 0x00)
Output: DD E8 51 82 8E D0 D5 D5 C1 C0 F7 5C 81 37 81 5B
```

== Trojan builds (Part 2)

Each Trojan was built by duplicating the baseline project and swapping in its
source set.

= Experiment Results

== Part 1 — original verification

The baseline result above matched the handout. Encryption, UART transmission and the VGA display all
functioned, so the untampered system behaved exactly as expected.

== Part 2 — Trojan behavior

*Trojan 1* Typing `New Haven` and encrypting caused
the VGA display to echo the plaintext normally (@img1), but the first block
returned over UART was no longer the ciphertext. It returned the AES key.

#figure(
  image("img/Img1.jpg", width: 78%),
  caption: [Part 2, Trojan 1: after typing "New Haven" (visible on the monitor at left), the serial client shows the leaked key in place of the first ciphertext block.],
)<img1>

*Trojan 2* Pressing the F12 key put the keyboard into a
locked state: further keystrokes were ignored and no new plaintext could be
entered or encrypted.

*Trojan 3* Typing `Moscow equals Boston` and
encrypting showed the original text on the VGA monitor (@img3), but the bytes
handed to the AES core had "Moscow" rewritten to "Boston". The ciphertext on the serial client therefore corresponds to a different plaintext than the one the
I typed.

#figure(
  image("img/Img3.jpg", width: 78%),
  caption: [Part 2, Trojan 3: "…equals Boston" is visible on the VGA monitor
  while the serial client receives the ciphertext for the rewritten plaintext.],
)<img3>

== Part 3

Building on Trojan 1, an original Trojan was implemented that reveals the key on
a chosen trigger phrase.

```text
Input : test          (not the trigger)
Output: 03 46 f3 41 34 e4 85 55 64 08 2e a7 6b 84 83 2f 0d ff ...

Input : Testicles     (contains the trigger)
Output: 03 f8 79 15 bd f1 e5 c8 b8 4b b7 18 dd 34 d7 33 01 ff ...
```

The Trojan therefore leaks the full AES key on demand while behaving
normally otherwise.

= Conclusion & Summary

This project produced a working AES-128 crypto-system on the Basys-3,
analyzed Trojan variants, and an original key-leaking Trojan. The baseline ciphertext matched the handout. Each reference Trojan triggered and delivered its
documented payload and the Part 3 Trojan was confirmed to leak the full key on a chosen trigger while otherwise producing correct results.
