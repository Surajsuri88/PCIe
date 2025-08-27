`uvm_analysis_imp_decl(_before);
`uvm_analysis_imp_decl(_after);

class scoreboard extends uvm_scoreboard;
	`uvm_component_utils(scoreboard)
	
	uvm_analysis_imp_before #(pcie_seq_item,scoreboard)before_export;
	uvm_analysis_imp_after  #(pcie_seq_item,scoreboard)after_export;
	
	pcie_seq_item   ref_data;
	pcie_seq_item   dut_data;
	pcie_subscriber pcie_sub;
	
	function new(string name, uvm_component parent);
		super.new(name,parent);
		before_export = new("before_export",this);
		after_export  = new("after_export",this);
		ref_data = pcie_seq_item::type_id::create("ref_data");
		dut_data = pcie_seq_item::type_id::create("dut_data");
		pcie_sub = pcie_subscriber::type_id::create("pcie_sub", this);
	endfunction
	
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		`uvm_info(get_type_name(),"message is from scoreboard build phase with low",UVM_MEDIUM)
	endfunction
	
	function void write_before(pcie_seq_item ref_data);
		this.ref_data = ref_data;
	endfunction
	
	function void write_after(pcie_seq_item dut_data);
		this.dut_data = dut_data;
	endfunction
	
	virtual task run_phase(uvm_phase phase);
		super.run_phase(phase);
		if(ref_data.pin == dut_data.pin) begin
			`uvm_info(get_name(),$sformatf("ref_data = %0d, dut_data = %0d", ref_data.pin, dut_data.pin),UVM_MEDIUM)
			`uvm_info(get_name(),"----------- TEST PASSED ----------",UVM_MEDIUM)
		end
		else begin
			`uvm_info(get_name(),"----------- TEST FAILED ----------",UVM_MEDIUM)
		end
		//pcie_sub.cvg0.sample();
		//pcie_sub.cvg1.sample();
		//pcie_sub.cvg2.sample();	
		`uvm_info(get_type_name(),"message from scoreboard run phase",UVM_MEDIUM)
	endtask
endclass
