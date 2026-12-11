class temperature_seq_item extends uvm_sequence_item;
  rand bit [7:0] temp;
  rand bit temp_valid;

  function new(string name = "temperature_seq_item");
    super.new(name);
  endfunction

  `uvm_object_utils_begin(temperature_seq_item)
    `uvm_field_int(temp, UVM_ALL_ON)
    `uvm_field_int(temp_valid, UVM_ALL_ON)
  `uvm_object_utils_end
endclass
