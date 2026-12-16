# Verilog Cheat Sheet (Day 2)

## 1. Module and ports
A **module** is one hardware block. Ports are its pins.

```verilog
module mux2 (
    input  wire a,      // input pin
    input  wire b,
    input  wire sel,
    output wire out     // output pin
);
    assign out = sel ? b : a;
endmodule
```

- Port directions: `input`, `output`, `inout`
- One module per file, file name = module name (`mux2.v`)
- Using a module inside another = **instantiation**:

```verilog
mux2 u_mux (.a(x), .b(y), .sel(s), .out(z));   // named ports: always use these
```

## 2. `wire` vs `reg`

| | `wire` | `reg` |
|---|---|---|
| What it is | A connection | A variable assigned in a procedure |
| Driven by | `assign`, a module output | an `always` (or `initial`) block |
| Becomes hardware | Plain wire / logic | **Logic** in `always @(*)`, **flip-flop** in `always @(posedge clk)` |

Trap: `reg` does **not** always mean a register. The `always` block decides that.
(In SystemVerilog, use `logic` for both.)

## 3. `assign` vs `always`

| Use | Syntax | Operator |
|---|---|---|
| Simple combinational logic | `assign y = a & b;` | `=` (implicit) |
| Combinational logic with if/case | `always @(*) begin ... end` | blocking `=` |
| Sequential logic (flip-flops) | `always @(posedge clk) begin ... end` | non-blocking `<=` |

Rules:
- In `always @(*)`, assign **every output on every path** (or give a default first). Otherwise you get an unwanted **latch**.
- In clocked blocks use `<=`. In combinational blocks use `=`. Never mix them in one block.
- Drive each signal from **one** place only.

```verilog
// combinational with a default (no latch)
always @(*) begin
    y = 1'b0;
    if (en) y = d;
end
```

## 4. Buses and numbers

```verilog
wire [7:0] data;        // 8 bits, bit 7 = MSB, bit 0 = LSB
data[3:0]               // lower 4 bits (part select)
data[7]                 // one bit
{a, b}                  // concatenation: joins bits
{4{1'b0}}               // replication: 4'b0000
```

Number format: `<width>'<base><value>`

| Literal | Meaning |
|---|---|
| `4'd9` | 4-bit decimal 9 |
| `8'hFF` | 8-bit hex FF |
| `4'b1010` | 4-bit binary |
| `1'b0` | single 0 bit |

Always give the width, so no bits get dropped or padded by surprise.

## 5. Reset: synchronous vs asynchronous

```verilog
// synchronous: reset is checked only at the clock edge
always @(posedge clk)
    if (reset) q <= 4'd0;
    else       q <= q + 4'd1;

// asynchronous: reset acts immediately, without waiting for the clock
always @(posedge clk or posedge reset)
    if (reset) q <= 4'd0;
    else       q <= q + 4'd1;
```

Seen in the HDLBits Count15 waveform: with the synchronous reset, `q` goes to 0 only at the **next rising edge** after `reset` goes high.

## 6. Common errors I hit

| Error | Cause | Fix |
|---|---|---|
| `'top_module' has already been declared` | Two modules with the same name in one file | One module per problem / unique names |
| `Unknown module type: top_module` | HDLBits testbench needs the name `top_module` | Keep `top_module` on HDLBits |
| `Simulator ran for too long`, dangling `clk` | Used the HDLBits sandbox page, no testbench drives inputs | Use the real problem page or write a testbench |

## 7. Interview prep

**Q: What's the difference between `wire` and `reg`?**
A `wire` is a connection, driven continuously by an `assign` or a module output; it stores nothing.
A `reg` is any signal assigned inside a procedural block (`always`/`initial`) and holds its value until assigned again.
Trap: `reg` does not mean register. In `always @(*)` it becomes combinational logic, in `always @(posedge clk)` a flip-flop. The block decides the hardware, not the keyword.

**Q: What's the difference between an `initial` block and an `always` block?**
`initial` runs once at time 0 and stops. It is used in testbenches (stimulus, `$finish`).
`always` runs again every time its sensitivity list fires (`@(posedge clk)`, `@(*)`).
`always` describes hardware; `initial` is mostly simulation. Some FPGA tools use it for power-up values, but ASIC flows ignore it, so use a reset there.

**Q: Name 2 things you can write in Verilog that won't synthesize.**
- Delays: `#10` (hardware has no "wait 10 ns" element)
- System tasks: `$display`, `$monitor`, `$finish`, `$random`
- `initial` blocks (in ASIC flows)
- File I/O: `$fopen` etc. (`$readmemh` only for ROM init on some FPGA tools)
- Loops without a fixed iteration count (`forever`, signal-dependent `while`)

Rule of thumb: anything about time passing or talking to the simulator is testbench-only.
