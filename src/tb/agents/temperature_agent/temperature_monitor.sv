class temperature_monitor extends uvm_monitor;
  `uvm_component_utils(temperature_monitor)

  uvm_analysis_port #(temperature_seq_item) temp_broadcast;
  virtual temperature_interface vif;

  function new(string name = "temperature_monitor", uvm_component parent = null);
    super.new(name, parent);
    temp_broadcast = new("temp_broadcast", this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual temperature_interface)::get(this, "", "vif", vif)) begin
      `uvm_fatal(get_type_name(), "vif get failed")
    end
  endfunction

  task run_phase(uvm_phase phase);
    temperature_seq_item req;
    forever begin
      @(vif.mon_cb);
      req = temperature_seq_item::type_id::create("req");
      req.temp = vif.mon_cb.temp;
      req.temp_valid = vif.mon_cb.temp_valid;
      temp_broadcast.write(req);
    end
  endtask
endclass
