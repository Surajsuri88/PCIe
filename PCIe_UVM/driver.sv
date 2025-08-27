class driver extends uvm_driver #(pcie_seq_item);
	`uvm_component_utils(driver)
	
	virtual pcie_interface intf;
	
	function new(string name, uvm_component parent);
		super.new(name,parent);
	endfunction

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db#(virtual pcie_interface)::get(this,"","pcie_interface",intf)) begin
			`uvm_error(get_type_name,"message is from driver")
		end
		`uvm_info(get_type_name(),"messagefrom driver build phase",UVM_MEDIUM)
	endfunction

	virtual task run_phase(uvm_phase phase);
		super.run_phase(phase);
		forever begin
			seq_item_port.get_next_item(req);
			req.print();
		 	@(posedge intf.clk)
			intf.shift_en  = req.shift_en;
         		intf.par_en    = req.par_en;
         		intf.scram_en  = req.scram_en;
         		intf.scram_rst = req.scram_rst;
         		intf.pin       = req.pin;
         		intf.l         = req.l;
         		intf.k_pin     = req.k_pin;
         		intf.de_en     = req.de_en;
        		intf.de_rst    = req.de_rst;
         		intf.pot       = req.pot;
			#1;
		 	req.print();
			`uvm_info(get_type_name(),$sformatf("shift_en = %0d, par_en = %0d, scram_en = %0d, scram_rst = %0d, pin = %0d, l = %0d, k_pin = %0d, de_en = %0d, de_rst = %0d, pot = %0d", intf.shift_en, intf.par_en, intf.scram_en, intf.scram_rst, intf.pin, intf.l, intf.k_pin, intf.de_en, intf.de_rst, intf.pot),UVM_MEDIUM)
			#1;
			seq_item_port.item_done();
			`uvm_info(get_type_name(),"message from driver build phase",UVM_MEDIUM)
		end
	endtask
endclass
