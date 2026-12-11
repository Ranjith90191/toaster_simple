class toaster_virtual_sequencer extends uvm_sequencer;
  `uvm_component_utils(toaster_virtual_sequencer)

  reset_sequencer rst_seqr;
  temperature_sequencer temp_seqr;
  toaster_sequencer tstr_seqr;

  function new(string name = "toaster_virtual_sequencer", uvm_component parent = null);
    super.new(name, parent);
  endfunction
endclass
