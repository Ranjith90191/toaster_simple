class reset_seq_item extends uvm_sequence_item;
  rand bit rst_n;
  rand bit [3:0] delay;

  function new(string name = "reset_seq_item");
    super.new(name);
  endfunction

  `uvm_object_utils_begin(reset_seq_item)
    `uvm_field_int(rst_n, UVM_ALL_ON)
    `uvm_field_int(delay, UVM_ALL_ON)
  `uvm_object_utils_end
endclass
