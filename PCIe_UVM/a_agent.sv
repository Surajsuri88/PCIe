class a_agent extends uvm_agent;
	`uvm_component_utils(a_agent)
	
	driver    dvr;
	a_monitor a_mon;
	sequencer sqr;
	
	function new(string name, uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		dvr   = driver   ::type_id::create("dvr",this);
		a_mon = a_monitor::type_id::create("a_mon",this);
		sqr   = sequencer::type_id::create("sqr",this);
		`uvm_info(get_type_name(),"Message from a_agent build phase",UVM_MEDIUM)
	endfunction
	
	virtual function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		dvr.seq_item_port.connect(sqr.seq_item_export);
		`uvm_info(get_type_name(),"message from a_agent connect phase", UVM_MEDIUM)
	endfunction
 endclass
   




