class sequence_1 extends uvm_sequence #(pcie_seq_item);
	pcie_seq_item req;
	
	`uvm_object_utils(sequence_1)

	function new(string name = "sequence_1");
		super.new(name);
	endfunction

	task body();
		req=pcie_seq_item::type_id::create("req");
		`uvm_do(req)
	endtask

endclass
