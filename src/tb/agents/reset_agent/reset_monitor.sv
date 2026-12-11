class reset_monitor extends uvm_monitor;
  `uvm_component_utils(reset_monitor)

  uvm_analysis_port #(bit) rst_broadcast;
  virtual reset_interface  vif;

  function new(string name = "reset_monitor", uvm_component parent = null);
    super.new(name, parent);
    rst_broadcast = new("rst_broadcast", this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual reset_interface)::get(this, "", "vif", vif)) begin
      `uvm_fatal(get_type_name(), "vif get failed")
    end
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      @(negedge vif.rst_n);
      rst_broadcast.write(1'b1);
      `uvm_info(get_type_name(), "reset asserted", UVM_HIGH)
      @(posedge vif.rst_n);
      rst_broadcast.write(1'b0);
      `uvm_info(get_type_name(), "reset deasserted", UVM_HIGH)
    end
  endtask
endclass
