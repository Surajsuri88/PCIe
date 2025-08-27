class p_agent extends uvm_agent;
	`uvm_component_utils(p_agent)
	
	p_monitor p_mon;
	
	function new(string name, uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	       	p_mon = p_monitor::type_id::create("p_mon", this);
		`uvm_info(get_type_name(),"message from p_agent build phase",UVM_MEDIUM)
	endfunction
	
	virtual task run_phase(uvm_phase phase);
		super.run_phase(phase);
		`uvm_info(get_type_name(),"message from p_agent run phase",UVM_MEDIUM)
	endtask
endclass




