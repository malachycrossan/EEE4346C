= Part 2 Cache Timing Channel Detection
== Overview
// My plan was to plot the way ownership and try to visually detect strange behavior
// Plotted initially and noticed gap so chose to use sample index as time
My plan was to plot the way ownership and try to visually detect strange behavior. I plotted the number of ways owned by each core over time. I noticed that there were gaps in the time axis, so I decided to use the sample index as a proxy for time instead. This allowed me to see the patterns more clearly.

// Explain what prime+probe would look like
The pattern that I was looking for was a prime+probe attack, which would manifest as a sudden increase in the number of ways owned by one core, followed by a regular pattern of transfers between two cores. As opposed to the psuedo-random behavior that would be expected in a benign scenario.

== Analysis
=== Parse Trace File
// python excerpt
#figure(
  raw(
    read("analysis.py")
    .split("\n")
    .slice(0,10)
    .join("\n")
  ),
  caption: []
)
// pandas dataframe
#raw(read("fig-dataframe.txt"))
=== Trace A
==== Initial visualization
#figure(
  image("TraceA_ways_owned.png"),
  caption: []
)
// Upon initial inspection I see two attack periods
==== Confirmation
//plot of attack
#figure(
  image("TraceA_ways_owned_snippet.png"),
  caption: []
)
==== Further inspection
// read tracefiles directly and define bounds to different periods
// attack0: 1001-1433 tro=c1 spy=c2
// pause:   1434-1496 tro=? spy=?
// attack1: 1497-2000 tro=c1 spy=c2
==== Attack confirmation
=== Trace B
==== Initial visualization
#figure(
  image("TraceB_ways_owned.png"),
  caption: []
)
// No obvious attack; benign
== Results
// attack periods for both Traces
// code snippet used to count bits transfered
#raw(read("fig-total_bits.txt"))
// plots of bits transfered over time
#figure(
  image("TraceA_cumulative_bits_transferred.png"),
  caption: []
)
#figure(
  image("TraceB_cumulative_bits_transferred.png"),
  caption: []
)

