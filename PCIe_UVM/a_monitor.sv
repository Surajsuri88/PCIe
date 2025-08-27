class a_monitor extends uvm_monitor;
	`uvm_component_utils(a_monitor)

	virtual pcie_interface intf;
	uvm_analysis_port#(pcie_seq_item)port_1;
	pcie_seq_item req;
	
	function new(string name, uvm_component parent);
		super.new(name,parent);
		port_1=new("port_1",this);
	endfunction
	
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db#(virtual pcie_interface)::get(this,"","pcie_interface",intf))
		begin
			`uvm_error(get_type_name,"error message is from a_monitor")
		end
		req = pcie_seq_item::type_id::create("req",this);
               `uvm_info(get_type_name(),"message from a_monitor build phase",UVM_MEDIUM)
       endfunction
       
       virtual task run_phase(uvm_phase phase);
	       super.run_phase(phase);
	       forever begin
		       @(posedge intf.clk)
		       req.shift_en = intf.shift_en;
		       req.par_en   = intf.par_en;
		       req.scram_en = intf.scram_en;
		       req.scram_rst= intf.scram_rst;
		       req.pin      = intf.pin;
		       req.l        = intf.l;
		       req.k_pin    = intf.k_pin;
		       req.de_en    = intf.de_en;
		       req.de_rst   = intf.de_rst;
		       #1;
		       `uvm_info(get_type_name(),$sformatf("shift_en = %0d, par_en = %0d, scram_en = %0d, scram_rst = %0d, pin = %0d, l = %0d, k_pin = %0d, de_en = %0d, de_rst = %0d", req.shift_en, req.par_en, req.scram_en, req.scram_rst, req.pin, req.l, req.k_pin, req.de_en, req.de_rst), UVM_MEDIUM)
		       #1;
		       //bfm logic
		       end
		       `uvm_info(get_type_name(),"message from a_monitor run phase",UVM_MEDIUM)
	       endtask
endclass

