#import "@preview/touying:0.7.4": *
#import themes.simple: *

#show: simple-theme.with(aspect-ratio: "16-9")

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

#set text(font: "Liberation Sans", size: 14pt)
#set par(justify: false)
#show raw.where(lang: "verilog"): it => rect(text(size: 6.5pt, it), width: 100%, radius: .5em, inset: 1em, fill: luma(97%))
#show raw.where(lang: "python"): it => rect(text(size: 10pt, it), width: 100%, radius: .5em, inset: 1em, fill: luma(97%))
#show raw.where(lang: "text"): it => rect(text(size: 10pt, it), width: 100%, radius: .5em, inset: 1em, fill: luma(97%))
#show figure: set align(left)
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
#let class = "EEL4346C: Hardware Security and Trusted Circuit Design"
#let title = "Project 4: Detection of the Studied Hardware-based Attacks"
#let description = ""
// #set document(author: author, title: title, description: description)

#coverpage(
  title: title,
  author,
  class,
  due_date: datetime(year: 2026, month: 11, day: 27),
  last_modified: datetime.today(),
)
// ---------------------------------------------------------------------------
// Outline
// ---------------------------------------------------------------------------
#[
#text(size: 24pt, weight: "bold")[Outline]
#v(1em)
- Lab 1: Hardware Trojan Design in AES Crypto-System
- Lab 2: Vulnerabilities of Computing Platforms
- Lab 4: Detection of the Studied Hardware-based Attacks
  - Part 1: Hardware Trojan detection in FPGA bit files
  - Part 2: Hardware information leakage detection
]
#pagebreak()

= Lab 1: Hardware Trojan Design in AES Crypto-System
== Overview
#columns(2)[
*Goal:* build, understand, and attack an AES-128 crypto-system implemented on a Basys-3 FPGA.

Tools used:
- Digilent Basys-3 (Artix-7 `xc7a35t`), PS/2 keyboard, VGA monitor
- Xilinx Vivado, VS Code, Open Serial Port Monitor

#colbreak()
*Part 1:* build the trusted design and verify encryption over UART

*Part 2:* build and trigger three reference Trojans

*Part 3:* design my own key-leaking Trojan
]

== Trojans Studied
#[
#set text(size: 11pt)
#table(
  columns: (auto, auto, 1fr),
  inset: 5pt,
  table.header([*Trojan*], [*Trigger*], [*Payload*]),
  [Trojan 1], [Plaintext starts with "New Haven"], [AES key replaces the first ciphertext block],
  [Trojan 2], [F12 key], [Keyboard locks until the board is reprogrammed (low power)],
  [Trojan 3], [Plaintext contains "Moscow"], [Rewrites "Moscow" to "Boston" before encryption],
  [My Trojan], [Chosen trigger phrase], [Leaks the full AES key over UART],
)
]
=== Part 1: Baseline verification
The trusted design matched the lab handout (switches = 0x00):
```text
Input : hardwaresecurity
Output: DD E8 51 82 8E D0 D5 D5 C1 C0 F7 5C 81 37 81 5B
```

=== Part 3: My Trojan
Built on Trojan 1: normal ciphertext unless the trigger appears, then the key is sent.
```text
Input : test          (not the trigger)
Output: 03 46 f3 41 34 e4 85 55 64 08 2e a7 6b 84 83 2f 0d ff ...

Input : Testicles     (contains the trigger)
Output: 03 f8 79 15 bd f1 e5 c8 b8 4b b7 18 dd 34 d7 33 01 ff ...
```
The leaked bytes match the master key `fb7915bdf1e5c8b84bb718dd34d733a5`.
== Results
#columns(2)[
#figure(
  image("../project_1/img/Img1.jpg", height: 52%),
  caption: [Trojan 1: "New Haven" on the monitor, key leaked over serial],
)
#colbreak()
#figure(
  image("../project_1/img/Img3.jpg", height: 52%),
  caption: [Trojan 3: "Boston" encrypted instead of the typed text],
)
]
Trojan 2 locked the keyboard after F12, as documented.

= Lab 2: Vulnerabilities of Computing Platforms
== Overview
#columns(2)[
*Goal:* use the gem5 architectural simulator to model a processor and perform cache timing attacks.

Tools used:
- Lab PC host, VirtualBox Linux VM
- gem5, gcc, VS Code

#colbreak()
*Part 1:* build gem5, run programs, calculate IPC

*Part 2:* full-system MESI two-level model, single-group Prime+Probe

*Part 3:* two-group Prime+Probe on a 4-way L2, then modified for an 8-way L2
]

== Part 1: gem5 and IPC
$ "IPC" = "sim_insts" / "numCycles" $

#table(
  columns: 5,
  align: (left, right, right, right, right),
  inset: 6pt,
  table.header([*Program*], [*sim\_ticks*], [*sim\_insts*], [*numCycles*], [*IPC*]),
  [`hello`], [5,984,500], [5,757], [11,970], [0.481],
  [`mytest`], [8,438,000], [7,327], [16,877], [0.434],
)

== Parts 2 & 3: Prime+Probe
#[
#set text(size: 12pt)
#table(
  columns: 6,
  align: (left, right, right, right, right, right),
  inset: 5pt,
  table.header([*Cache*], [*Size*], [*Assoc.*], [*Line*], [*Sets*], [*Index : offset*]),
  [L1-I / L1-D (per core)], [32 kB], [2], [64 B], [256], [`[13:6] : [5:0]`],
  [L2 (shared)], [256 kB], [4], [64 B], [1024], [`[15:6] : [5:0]`],
)
]
The trojan sends an alternating `1010...` pattern and the spy times its probes of an L2 set.

#table(
  columns: 3,
  align: (left, left, right),
  inset: 6pt,
  table.header([*Attack*], [*Decoding rule*], [*Accuracy*]),
  [Single group, 4-way L2], [latency > 650 cycles = 1], [41/49 = 83.7%],
  [Two group, 4-way L2], [odd set slower than even = 1], [47/50 = 94.0%],
  [Two group, 8-way L2], [odd set slower than even = 1], [46/48 = 95.8%],
)
The 8-way L2 (512 kB) keeps 1024 sets, so only the prime/probe loops grew from 4 to 8 accesses.

// Lab 3 was not completed; keep Lab 4's section number
#counter(heading).update(3)
= Lab 4: Detection of the Studied Hardware-based Attacks
== Part 1 Hardware Trojan Detection in FPGA bit files
=== Objective
The objective of this part is to identify the bitfiles that have been infected. An infected bitfile will either produce an incorrect output, increase power consumption or have a longer delay.

*Design A*
#grid(columns: 5, gutter: 1em,
  "Bit Files","1","2","3","4",
  "Trojan A1","Infected","Free",    "Free",    "Infected",
  "Trojan A2","Free",    "Infected","Free",    "Infected",
  "Trojan A3","Infected","Infected","Free",    "Free",
  "Trojan A4","Free",    "Free",    "Infected","Infected",
  "Trojan A5","Infected","Free",    "Infected","Free",
  "Trojan A6","Infected","Infected","Free",    "Free",
)

#pagebreak()
=== Method 1
To test the accuracy of the outputs, I first attempted to input all 256 8-bit combinations into the FPGA and compare them to the expected results. I used a python script to generate the expected results based on the description of the intended circuit. Scanning through all combinations on the FPGA Board took too long.

#pagebreak()
=== Method 2
#columns(2)[
I pivoted to automating the process using an ESP32 Development board. The setup is shown in @ESP32-setup.

I wired the FPGA's Pmod connectors to GPIO pins on the ESP32 Development board. I then utilized AI to write a simple program that steps through all possible input combinations and records the results to a CSV. After configuring and troubleshooting that program to match my setup, I ran the scan for each bitfile. A demonstration video is available at this link:\ #link("https://photos.app.goo.gl/Y2fDVBaT3TNCTASV7")

#colbreak()
#figure(
  image("Part1/ESP32-setup.jpg", height: 100%),
  caption: [ESP32 Development board Setup]
) <ESP32-setup>
]

#pagebreak()
=== Results
#let results = csv("Part1/Scans/Results.csv")
#let results_columns = results.first().len()
#let results_rows = results.len()

#[
#set text(size: 9pt)
#grid(
  columns: results_columns,
  gutter: 1em,
  ..results.slice(0,8).flatten(),
  grid.cell(colspan: results_columns, align(center, text(size: 20pt, sym.dots))),
  ..results.slice(results_rows - 8).flatten(),
)
]

==== Input = 0x05
When the input is 0x05 (0b00000101) which corresponds to SW0 and SW2 being set high, the expected output is 0x2D but the output from all the infected files differed from this. Infected files from A1 produced 0x25 (0b00100101) and infected files the rest produced 0x3D (0b00111101)

== Part 2 Hardware Information Leakage Detection
=== Overview
// My plan was to plot the way ownership and try to visually detect strange behavior
// Plotted initially and noticed gap so chose to use sample index as time
My plan was to plot the way ownership and try to visually detect strange behavior. I plotted the number of ways owned by each core over time. I noticed that there were gaps in the time axis, so I decided to use the sample index as a proxy for time instead. This allowed me to see the patterns more clearly.

// Explain what prime+probe would look like
The pattern that I was looking for was a prime+probe attack, which would manifest as a sudden increase in the number of ways owned by one core, followed by a regular pattern of transfers between two cores. As opposed to the psuedo-random behavior that would be expected in a benign scenario.

#pagebreak()
=== Analysis
==== Parse Trace File
#columns(2)[
// python excerpt
#figure(
  raw(lang: "python",
    read("Part2/analysis.py")
    .split("\n")
    .slice(0,10)
    .join("\n")
  ),
  caption: [Lines 1-11 of analysis.py]
)
#colbreak()

// pandas dataframe
#figure(
  raw(read("Part2/fig-dataframe.txt")),
  caption: [Pandas dataframe of the trace file]
)
]

==== Trace A
===== Initial visualization
#figure(
  image("Part2/TraceA_ways_owned.png"),
  caption: [Initial visualization of ways owned by each core]
)

Upon initial inspection I see two attack periods. The first one is from around sample 1000 to 1400 and the second one is from around sample 1500 to 2000. There is some sort of pause in the middle where core 1 owns many of the ways.

===== Confirmation
//plot of attack
#figure(
  image("Part2/TraceA_ways_owned_snippet.png"),
  caption: [Zoomed in view of ways owned per core at the beginning of the first attack period]
)
I have identified the first attack as a prime+probe attack. core1 owns all of the ways at the beginning of the attack and then core2 takes ownership every couple of samples. This is consistent with the expected behavior of a prime+probe attack.

#pagebreak()
===== Further inspection
I read tracefiles directly to define bounds to different attack periods.
```
attack0: 1001-1433 tro=c1 spy=c2
pause:   1434-1496 tro=none spy=none
attack1: 1497-2000 tro=c1 spy=c2
```

#pagebreak()
==== Trace B
===== Initial visualization
#figure(
  image("Part2/TraceB_ways_owned.png"),
  caption: [Initial visualization of ways owned by each core]
)
I found no evidence of an attack in Trace B. The behavior is consistent with benign behavior, as the ownership of ways is pseudo-random and there are no periods where one core owns all of the ways.
#pagebreak()
=== Results
==== Attack periods for both Traces

```
Trace A:
  benign:  0-1000 tro=none spy=none
  attack0: 1001-1433 tro=c1 spy=c2
  pause:   1434-1496 tro=none spy=none
  attack1: 1497-2000 tro=c1 spy=c2

Trace B:
  benign:  0-2000 tro=none spy=none
```

#pagebreak()
==== Cumulative bits transferred
#columns(2)[
// code snippet used to count bits transfered
#figure(caption: [Code snippet used to count bits transfered],)[
```python
# check for transfered bits:
# trojan (0 -> 1) and spy (8 -> 7) in the same step
TROJAN = "core1"
SPY = "core2"
bit_sent = (
    (df[TROJAN].shift() == 0) & (df[TROJAN] == 1)
    & (df[SPY].shift() == 8) & (df[SPY] == 7)
)

# running count of total bits
df["total_bits"] = bit_sent.cumsum()
```
]
#colbreak()
#figure(
  raw(lang: "text", read("Part2/fig-total_bits.txt")),
  caption: [Dataframe with running count of total bits transfered in last column],
)
]

// plots of bits transfered over time
#figure(
  image("Part2/TraceA_cumulative_bits_transferred.png"),
  caption: [Cumulative bits transfered over time for Trace A]
)
#figure(
  image("Part2/TraceB_cumulative_bits_transferred.png"),
  caption: [Cumulative bits transfered over time for Trace B]
)

