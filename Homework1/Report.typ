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

#set page(margin:.5in)
#set text(font: "Liberation Serif", size: 12pt)
#set par(justify: false)
#show raw.where(lang: "python"): it => rect(text(size: 8pt,it), width: 100%, radius: .5em, inset: 0.5em,)
#show math.equation.where(block: true):  it => rect(it,radius: 1em, inset: 1em, fill: silver)
#set math.equation(numbering: "Eq 1")
#set figure(kind: image)
#set heading(numbering: "1.1.a.1")
#let mathHeading(content) = text(
  size: 15pt,
  fill: blue.darken(40%),
  content,
)

//#set page(height: auto)

// Footer with "Page X of Y"
#show: page.with(
  footer: align(center)[#context[
    Page #counter(page).display() of #counter(page).final().first()
  ]],
)

#let author = (
  "Malachy Crossan",
  )
#let class = "EEE4775: Real Time Systems"
#let title = "Project 2: Simultaneous LED Blinking and Serial Output"
#let description = ""
#set document(author: author, title: title, description: description)

#coverpage(
  title: title,
  author,
  class,
  due_date: datetime(year: 2026, month: 9, day: 25),
  last_modified: datetime.today(),
)

#counter(heading).update(1)
== Problem 1 - Caesar Cipher Cryptanalysis
/* The following ciphertext was produced by encrypting an English plaintext with a Caesar cipher. The encryption rule is c = (p+k) mod 26 where the key k is unknown. Spaces between words have been preserved in the ciphertext.
use the following english unigram probabilities:
Letter A B C D E F G H I J K L M N O P Q R S T U V W X Y Z
p(x) .080 .015 .030 .040 .130 .020 .015 .060 .065 .005 .005 .035 .030 .070 .080 .020 .002 .065 .060 .090 .030 .010 .015 .005 .020 .002

*/
// Ciphertext: "OHYKDHYL ZLJBYPAF YLXBPYLZ JHYLMBS KLZPNU"
===
#raw(read("p1a.py"),lang: "python")

#table(columns: 3,
  "Ciphertext letter", "Count", "Normalized frequency f(c)",
  ..csv("letter_counts.csv").slice(1).flatten()
)

===
#raw("...\n" + read("p1b.py").split("\n").slice(24).join("\n"),lang: "python")
#table(columns: 2,
  "Shift", $phi(i)$,
  ..csv("shifts.csv").slice(1).flatten()
)
===
#raw("...\n" + read("p1c.py").split("\n").slice(37).join("\n"),lang: "python")
The top three shifts with the highest phi values are 7, 20, and 11.
Decoding the ciphertext with these shifts gives the following plaintexts:
```
Shift 7: HARDWARE SECURITY REQUIRES CAREFUL DESIGN
Shift 20: UNEQJNER FRPHEVGL ERDHVERF PNERSHY QRFVTA
Shift 11: DWNZSWNA OAYQNEPU NAMQENAO YWNABQH ZAOECJ
```


== References

== AI Usage
I used ai for some syntax specific python code.
