class toaster_full_test extends toaster_base_test;
  `uvm_component_utils(toaster_full_test)

  function new(string name = "toaster_full_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    toaster_virtual_seq vseq;
    phase.raise_objection(this);
    vseq = toaster_virtual_seq::type_id::create("vseq");
    vseq.start(env.vseqr);
    #100ns;
    phase.drop_objection(this);
  endtask
endclass
