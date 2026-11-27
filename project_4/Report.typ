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
= Lab 1
= Lab 2
= Lab 3
= Lab 4
== Part 1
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
To test the accuracy of the outputs I first attempted to input all 256 8-bit combinations into the FPGA and compare them to the expected results. I used a python script to generate the expected results but actually scanning through all combinations on the FPGA Board took too long.

#pagebreak()
=== Method 2
#columns(2)[
I pivoted to automating the process using an ESP32 Development board. The setup is shown in @ESP32-setup.

I wired the FPGA's Pmod connectors to GPIO pins on the ESP32 Development board. I then utilized AI to write a simple program that steps through all possible input combinations and records the results to a CSV. After configuring and troubleshooting that program to match my setup, I ran the scan for each bitfile. A demonstration video is available at this link: https://photos.app.goo.gl/Y2fDVBaT3TNCTASV7
#colbreak()
#figure(
  image("Part1/ESP32-setup.jpg", height: 100%),
  caption: [ESP32 Development board Setup]
) <ESP32-setup>
]

#pagebreak()
=== Results
#let results = csv("Part1/Scans/Results.csv")
#grid(
columns: results.first().len(),
gutter: 1em,
..results.flatten().slice(1,2)
)
== Part 2
=== Objective
