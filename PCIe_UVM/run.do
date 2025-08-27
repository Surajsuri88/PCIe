#vlib work
#vlog top.sv  +acc
#vsim work.top +UVM_VERBOSITY=UVM_MEDIUM -l run.log
#run -all

vlib work

vlog  top.sv +acc +cover  
vsim work.top +UVM_VERBOSITY+UVM_MEDIUM -l run.log
coverage report -detail
#run -all
