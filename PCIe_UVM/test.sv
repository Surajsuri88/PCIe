class test extends uvm_test;
	`uvm_component_utils(test);
	
	environment env;
	//sequence_1 seq1;
	pcie_sequence seq;
	
	function new(string name, uvm_component parent);
		super.new(name, parent);
	endfunction
	
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		env = environment::type_id::create("env",this);
		`uvm_info(get_type_name(),"message is from test build phase with low",UVM_MEDIUM)
	endfunction
	
	task run_phase(uvm_phase phase);
		super.run_phase(phase);
		//seq1=sequence_1::type_id::create("seq1",this);
		seq = pcie_sequence::type_id::create("seq");
		phase.raise_objection(this);
		begin
			//seq1.start(env.a_agt.sqr);
			seq.start(env.a_agt.sqr);
		end	
		phase.drop_objection(this);
  		 `uvm_info(get_type_name(),"message from test run phase",UVM_MEDIUM)
        endtask
endclass
