class pcie_seq_item extends uvm_sequence_item;

   rand bit shift_en;
   rand bit par_en;
   rand bit scram_en;
   rand bit scram_rst;
   rand bit [7:0]pin;
   rand bit l;
   rand bit k_pin;
   rand bit de_en;
   rand bit de_rst;
   rand bit [7:0]pot;
   
   `uvm_object_utils_begin(pcie_seq_item)
	`uvm_field_int(shift_en,  UVM_BIN|UVM_ALL_ON)
	`uvm_field_int(par_en,    UVM_BIN|UVM_ALL_ON)
	`uvm_field_int(scram_en,  UVM_BIN|UVM_ALL_ON)
	`uvm_field_int(scram_rst, UVM_BIN|UVM_ALL_ON)
	`uvm_field_int(pin,       UVM_BIN|UVM_ALL_ON)
	`uvm_field_int(l,         UVM_BIN|UVM_ALL_ON)
	`uvm_field_int(k_pin,     UVM_BIN|UVM_ALL_ON)
	`uvm_field_int(de_en,     UVM_BIN|UVM_ALL_ON)
	`uvm_field_int(de_rst,    UVM_BIN|UVM_ALL_ON)
	`uvm_field_int(pot,       UVM_BIN|UVM_ALL_ON)
   `uvm_object_utils_end
   
   function new(string name = "pcie_seq_item");
	   super.new(name);
   endfunction
endclass
