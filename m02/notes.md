# m02 notes: combinational logic

A latch gets inferred when a signal isn't assigned on every path
through an `always @(*)` block.

Prevent it with an `else`, a `default`, or a default value on the first line.

Solved twice (assign and always): Mux2to1