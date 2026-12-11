class toaster_coverage extends uvm_subscriber #(toaster_seq_item);
  `uvm_component_utils(toaster_coverage)

  toaster_seq_item tr;

  covergroup cg_toaster;
    cp_level: coverpoint tr.level {
      bins zero_as_one = {0};
      bins normal[] = {[1:7]};
    }
    cp_buttons: coverpoint {tr.start, tr.cancel, tr.bagel, tr.defrost, tr.reheat} {
      bins none = {5'b00000};
      bins start = {5'b10000};
      bins cancel = {5'b01000};
      bins bagel = {5'b00100};
      bins defrost = {5'b00010};
      bins reheat = {5'b00001};
      bins multi = default;
    }
    cp_heaters: coverpoint {tr.heater_outer_en, tr.heater_inner_en} {
      bins off = {2'b00};
      bins bagel_only = {2'b01};
      bins both_on = {2'b11};
      illegal_bins outer_only = {2'b10};
    }
    cp_eject: coverpoint tr.eject;
    cp_err_led: coverpoint tr.err_led;
    cp_beep: coverpoint tr.beep;

    cx_mode_level: cross cp_level, cp_heaters;
  endgroup

  function new(string name = "toaster_coverage", uvm_component parent = null);
    super.new(name, parent);
    cg_toaster = new();
  endfunction

  function void write(toaster_seq_item t);
    tr = t;
    cg_toaster.sample();
  endfunction

  function void report_phase(uvm_phase phase);
    `uvm_info(get_type_name(), $sformatf("Functional Coverage: %0.2f%%", cg_toaster.get_inst_coverage()), UVM_NONE)
  endfunction
endclass
