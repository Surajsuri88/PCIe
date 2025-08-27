class environment extends uvm_env;
	`uvm_component_utils(environment)
	
	a_agent    a_agt;
	p_agent    p_agt;
	scoreboard scbd;
	
	function new(string name, uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	       	a_agt = a_agent   ::type_id::create("a_agt",this);
		p_agt = p_agent   ::type_id::create("p_agt",this);
		scbd  = scoreboard::type_id::create("scbd",this);
		`uvm_info(get_type_name(),"message from environment build phase",UVM_MEDIUM)
	endfunction
	
	virtual function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		a_agt.a_mon.port_1.connect(scbd.before_export);
		p_agt.p_mon.port_2.connect(scbd.after_export);
	endfunction
	
	virtual function void end_of_elaboration_phase(uvm_phase phase);
		super.end_of_elaboration_phase(phase);
		uvm_top.print_topology();
		`uvm_info(get_type_name(),"message from environment end_of_elaboration phase",UVM_MEDIUM)
	endfunction
	
	virtual task run_phase(uvm_phase phase);
		super.run_phase(phase);
		`uvm_info(get_type_name(),"message from environment run phase",UVM_MEDIUM)
	endtask
endclass
