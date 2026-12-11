class toaster_virtual_seq extends uvm_sequence;
  `uvm_object_utils(toaster_virtual_seq)
  `uvm_declare_p_sequencer(toaster_virtual_sequencer)

  function new(string name = "toaster_virtual_seq");
    super.new(name);
  endfunction

  task body();
    reset_seq r_seq;
    temperature_seq t_norm_seq, t_hot_seq;
    toaster_seq tstr_seq;
    r_seq = reset_seq::type_id::create("r_seq");
    r_seq.start(p_sequencer.rst_seqr);
    t_norm_seq = temperature_seq::type_id::create("t_norm_seq");
    tstr_seq = toaster_seq::type_id::create("tstr_seq");
    fork
      t_norm_seq.start(p_sequencer.temp_seqr);
      tstr_seq.start(p_sequencer.tstr_seqr);
    join_any
    disable fork;
    t_hot_seq = temperature_seq::type_id::create("t_hot_seq");
    fork
      tstr_seq.press_btn(.start(1), .level(3'd3), .wait_done(0));
      t_hot_seq.start(p_sequencer.temp_seqr);
    join
    r_seq.start(p_sequencer.rst_seqr);
  endtask
endclass
