class temperature_agent extends uvm_agent;
  `uvm_component_utils(temperature_agent)

  temperature_sequencer seqr;
  temperature_driver drv;
  temperature_monitor mon;

  function new(string name = "temperature_agent", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    mon = temperature_monitor::type_id::create("mon", this);
    if (get_is_active() == UVM_ACTIVE) begin
      seqr = temperature_sequencer::type_id::create("seqr", this);
      drv = temperature_driver::type_id::create("drv", this);
    end
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    if (get_is_active() == UVM_ACTIVE) begin
      drv.seq_item_port.connect(seqr.seq_item_export);
    end
  endfunction
endclass
