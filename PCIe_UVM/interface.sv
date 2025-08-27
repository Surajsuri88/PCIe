interface pcie_interface(input bit clk, rst);
	logic shift_en;
	logic par_en;
	logic scram_en;
	logic scram_rst;
	logic [7:0] pin;
	logic l;
	logic k_pin;
	logic de_en;
	logic de_rst;
       	logic [7:0] pot;
endinterface    
