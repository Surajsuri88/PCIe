class p_monitor extends uvm_monitor;
	`uvm_component_utils(p_monitor)
	
	uvm_analysis_port#(pcie_seq_item)port_2;	
	virtual pcie_interface intf;
	pcie_seq_item req;
	
	function new(string name, uvm_component parent);
		super.new(name,parent);
		port_2=new("port_2",this);
	endfunction
	
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		req = pcie_seq_item::type_id::create("req", this);
		if(!uvm_config_db#(virtual pcie_interface)::get(this, "", "pcie_interface", intf)) begin
			`uvm_error(get_type_name,"error message is from p_monitor")
		end
		`uvm_info(get_type_name(),"message from p_monitor build phase",UVM_MEDIUM)
	endfunction
	
	virtual task run_phase(uvm_phase phase);
		super.run_phase(phase);
		forever begin
			@(posedge intf.clk)
			req.pot = intf.pot;
			#1;
			req.print();
			`uvm_info(get_type_name(),$sformatf("pot = %0d", req.pot),UVM_MEDIUM)
			#1;
			`uvm_info(get_type_name(),"message from p_monitor run phase",UVM_MEDIUM)
		end
	endtask
endclass


