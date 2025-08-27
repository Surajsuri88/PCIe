`include "uvm_macros.svh"
import uvm_pkg::*;

`include "sequence_item.sv"
//`include "sequence_1.sv"
`include "pcie_sequence.sv"
`include "sequencer.sv"
`include "driver.sv"
`include "a_monitor.sv"
`include "a_agent.sv"
`include "p_monitor.sv"
`include "p_agent.sv"
`include "subscriber.sv"
`include "scoreboard.sv"
`include "environment.sv"
`include "test.sv"
`include "interface.sv"
`include "pcie_rtl.sv"
`include "assertions.sv"

module top;
	bit clk, rst;

	always #5 clk=~clk;

	pcie_interface intf(clk,rst);

	top_module_register dut(.pot(intf.pot), 
				.pin(intf.pin), 
				.clk(intf.clk), 
				.rst(intf.rst), 
				.l(intf.l), 
				.shift_en(intf.shift_en),
				.k_pin(intf.k_pin),
				.par_en(intf.par_en),
				.scram_en(intf.scram_en),
				.scram_rst(intf.scram_rst),
				.de_en(intf.de_en),
				.de_rst(intf.de_rst));

	initial begin
		uvm_config_db#(virtual pcie_interface)::set(null, "", "pcie_interface", intf);
	end
	
	initial begin
		run_test ("test");
	end
endmodule
