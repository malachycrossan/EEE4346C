= Part 2 Cache Timing Channel Detection
== Overview
// My plan was to plot the way ownership and try to visually detect strange behavior
// Plotted initially and noticed gap so chose to use sample index as time
// Explain what prime+probe would look like
== Analysis
=== Parse Trace File
// python excerpt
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

