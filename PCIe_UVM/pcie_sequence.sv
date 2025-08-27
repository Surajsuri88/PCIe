class pcie_sequence extends uvm_sequence #(pcie_seq_item);
	`uvm_object_utils(pcie_sequence);
	
	pcie_seq_item req[12];
	
	function new(string name = "pcie_sequence");
		super.new(name);
	endfunction
	
	virtual task body();
		foreach(req[i])begin
			req[i]=pcie_seq_item::type_id::create($sformatf("req[i]=%0d",req[i]));
		end
		repeat(20) begin
			start_item(req[0]);
			assert(req[0].randomize()with{ req[0].scram_en==0;
						       req[0].scram_rst==0;
						       req[0].k_pin==0;
						       req[0].l==0;
						       req[0].shift_en==0;
						       req[0].par_en==0;
						       req[0].de_en==0;
						       req[0].de_rst==0;})
			finish_item(req[0]);
		/*repeat(10)
		@(posedge uvm_sequence_done);
		for(int i=1; i<=11; i++) 
			pkt[i].scram_en  = 1;
			pkt[i].scram_rst = pkt[i-1].scram_rst;
			pkt[i].k_pin     = pkt[i-1].k_pin;
			pkt[i].l         = pkt[i-1].l;
			pkt[i].shift_en  = pkt[i-1].shift_en;
			pkt[i].par_en    = pkt[i-1].par_en;
			pkt[i].de_en     = pkt[i-1].de_en;
			pkt[i].de_rst    = pkt[i-1].de_rst;
			
		repeat(10)
		@(posedge uvm_sequence_done);
		#10;
		start_item(req[1]);
		assert(req[1].randomize()with{ req[1].scram_en  == 1;
                			       req[1].scram_rst == req[0].scram_rst;
					       req[1].k_pin     == req[0].k_pin;
					       req[1].l         == req[0].l;
					       req[1].shift_en  == req[0].shift_en;
					       req[1].par_en    == req[0].par_en;
					       req[1].de_en     == req[0].de_en;
					       req[1].de_rst    == req[0].de_rst;
		foreach(pin[i])
			pin==req[0].pin;});
		finish_item(req[1]);
		#10;			
		start_item(req[2]);
		assert(req[2].randomize()with{ req[2].scram_en  ==  req[1].scram_en;
               				       req[2].scram_rst == 1;
                                               req[2].k_pin == req[1].k_pin;
                                               req[2].l == req[1].l;
                                               req[2].shift_en == req[1].shift_en;
                                               req[2].par_en == req[1].par_en;
                                               req[2].de_en == req[1].de_en;
                                               req[2].de_rst == req[1].de_rst;
		foreach(pin[i])
			pin==req[0].pin;});
		finish_item(req[2]);
		#90;
		start_item(req[3]);
		assert(req[3].randomize()with{ req[3].scram_en == req[2].scram_en;
                  			       req[3].scram_rst == req[2].scram_rst;
                                               req[3].k_pin == 0;
                                               req[3].l == req[2].l;
                                               req[3].shift_en == req[2].shift_en;
                                               req[3]. par_en == req[2].par_en;
                                               req[3].de_en == req[2].de_en;
                                               req[3].de_rst == req[2].de_rst;
		foreach(pin[i])
			pin==req[0].pin;});
		finish_item(req[3]);
		#90;
		start_item(req[4]);
		assert(req[4].randomize()with{ req[4].scram_en == req[3].scram_en;
                 req[4].scram_rst == req[3].scram_rst;
                 req[4].k_pin == 1;
                 req[4].l == req[3].l;
                 req[4].shift_en == req[3].shift_en;
                 req[4].par_en == req[3].par_en;
                 req[4].de_en == req[3].de_en;
                 req[4].de_rst == req[3].de_rst;
				 foreach(pin[i])
				pin==req[0].pin;});
			finish_item(req[4]);
			#100;
			start_item(req[5]);
                 assert(req[5].randomize()with{ req[5].scram_en == req[4].scram_en;
                                                req[5].scram_rst == req[4].scram_rst;
                                                req[5].k_pin == req[4].k_pin;
                                                req[5].l == 1;
                                                req[5].shift_en == req[4].shift_en;
                                                req[5].par_en == req[4].par_en;
                                                req[5].de_en == req[4].de_en;
                                                req[5].de_rst == req[4].de_rst;
		foreach(pin[i])
				pin==req[0].pin;});
				 finish_item(req[5]);
				 #100;
				 start_item(req[6]);
             assert(req[6].randomize()with{ req[6].scram_en == req[5].scram_en;
                 req[6].scram_rst == req[5].scram_rst;
                 req[6].k_pin == req[5].k_pin;
                 req[6].l == req[5].l;
                 req[6].shift_en == 1;
                 req[6].par_en == req[5].par_en;
                 req[6].de_en == req[5].de_en;
                 req[6].de_rst == req[5].de_rst;
				 foreach(pin[i])
				pin==req[0].pin;});
			finish_item(req[6]);
				 #30;
		 start_item(req[7]);
                 assert(req[7].randomize()with{ req[7].scram_en == req[6].scram_en;
                 req[7].scram_rst == req[6].scram_rst;
                 req[7].k_pin == req[6].k_pin;
                 req[7].l == req[6].l;
                 req[7].shift_en == req[6].shift_en;
                 req[7].par_en== 0;
                 req[7].de_en == req[6].de_en;
                 req[7].de_rst ==req[6].de_rst;
				 foreach(pin[i])
				pin==req[0].pin;});
			finish_item(req[7]);
				 #30;			
                start_item(req[8]);
                assert(req[8].randomize()with{ req[8].scram_en == req[7].scram_en;
                 req[8].scram_rst == req[7].scram_rst;
                 req[8].k_pin == req[7].k_pin;
                 req[8].l == req[7].l;
                 req[8].shift_en == req[7].shift_en;
                 req[8].par_en == 1;
                 req[8].de_en == req[7].de_en;
                 req[8].de_rst == req[7].de_rst;
				 foreach(pin[i])
				pin==req[0].pin;});
			finish_item(req[8]);
			#30;			
			start_item(req[9]);
			assert(req[9].randomize()with{ req[9].scram_en == req[8].scram_en;
                 req[9].scram_rst == req[8].scram_rst;
                 req[9].k_pin == req[8].k_pin;
                 req[9].l == req[8].l;
                 req[9].shift_en == req[8].shift_en;
                 req[9].par_en == req[8].par_en;
                 req[9].de_en == 1;
                 req[9].de_rst == req[8].de_rst;
				 foreach(pin[i])
				pin==req[0].pin;});
			finish_item(req[9]);
			#10;
			start_item(req[10]);
                assert(req[10].randomize()with{ req[10].scram_en == req[9].scram_en;
                 req[10].scram_rst == req[9].scram_rst;
                 req[10].k_pin == req[9].k_pin;
                 req[10].l == req[9].l;
                 req[10].shift_en == req[9].shift_en;
                 req[10].par_en == req[9].par_en;
                 req[10].de_en == req[9].de_en;
                 req[10].de_rst == 0;
				 foreach(pin[i])
				pin==req[0].pin;});
				 finish_item(req[10]);
				 #10;
                 start_item(req[11]);
                 assert(req[11].randomize()with{ req[11].scram_en == req[10].scram_en;
                 req[11].scram_rst == req[10].scram_rst;
                 req[11]. k_pin == req[10].k_pin;
                 req[11].l == req[10].l;
                 req[11].shift_en == req[10].shift_en;
                 req[11].par_en == req[10].par_en;
                 req[11].de_en == req[10].de_en;
                 req[11]. de_rst == 1;
				 foreach(pin[i])
				pin==req[0].pin;});
				 finish_item(req[11]);
				 #10; */
		end
	endtask
endclass
