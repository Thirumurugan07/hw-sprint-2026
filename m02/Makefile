.PHONY: all mux dec rca latch clean
all: mux dec rca latch

mux:
	iverilog -g2005 -Wall -Wno-timescale -o mux.vvp mux4.v tb_mux4.v && vvp mux.vvp
dec:
	iverilog -g2005 -Wall -Wno-timescale -o dec.vvp decoder3to8.v tb_decoder3to8.v && vvp dec.vvp
rca:
	iverilog -g2005 -Wall -Wno-timescale -o rca.vvp rca4.v tb_rca4.v && vvp rca.vvp
latch:
	iverilog -g2005 -Wall -Wno-timescale -o latch.vvp latch_bug.v tb_latch_bug.v && vvp latch.vvp
clean:
	rm -f *.vvp
