class toaster_seq_item extends uvm_sequence_item;
  rand bit start;
  rand bit cancel;
  rand bit bagel;
  rand bit defrost;
  rand bit reheat;
  rand bit [2:0] level;
  rand bit need_wait;

  bit heater_outer_en;
  bit heater_inner_en;
  bit eject;
  bit busy_led;
  bit bagel_led;
  bit defrost_led;
  bit err_led;
  bit beep;

  function new(string name = "toaster_seq_item");
    super.new(name);
  endfunction

  `uvm_object_utils_begin(toaster_seq_item)
    `uvm_field_int(start, UVM_ALL_ON)
    `uvm_field_int(cancel, UVM_ALL_ON)
    `uvm_field_int(bagel, UVM_ALL_ON)
    `uvm_field_int(defrost, UVM_ALL_ON)
    `uvm_field_int(reheat, UVM_ALL_ON)
    `uvm_field_int(level, UVM_ALL_ON)
    `uvm_field_int(need_wait, UVM_ALL_ON)
    `uvm_field_int(heater_outer_en, UVM_ALL_ON)
    `uvm_field_int(heater_inner_en, UVM_ALL_ON)
    `uvm_field_int(eject, UVM_ALL_ON)
    `uvm_field_int(busy_led, UVM_ALL_ON)
    `uvm_field_int(bagel_led, UVM_ALL_ON)
    `uvm_field_int(defrost_led, UVM_ALL_ON)
    `uvm_field_int(err_led, UVM_ALL_ON)
    `uvm_field_int(beep, UVM_ALL_ON)
  `uvm_object_utils_end
endclass
