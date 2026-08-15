verilator:
	verilator --binary -j 0 --trace *.sv -o ../sim
	./sim
	gtkwave waveform.vcd

iverilog:
	iverilog -g2012 -o sim.vvp *.sv
	vvp sim.vvp
	gtkwave waveform.vcd

cleanator:
	@rm -r ./obj_dir sim *.vcd
	@ls
	@ls
	@ls
	@ls
	@ls

iclean:
	@rm *.vvp *.vcd
	@ls
	@ls
	@ls
	@ls
	@ls
