class temperature_driver extends uvm_driver #(temperature_seq_item);
  `uvm_component_utils(temperature_driver)

  virtual temperature_interface vif;
  int N = 4;

  function new(string name = "temperature_driver", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual temperature_interface)::get(this, "", "vif", vif)) begin
      `uvm_fatal(get_type_name(), "vif get failed")
    end
  endfunction

  task run_phase(uvm_phase phase);
    vif.drv_cb.temp <= 8'd0;
    vif.drv_cb.temp_valid <= 1'b0;
    forever begin
      seq_item_port.get_next_item(req);
      @(vif.drv_cb);
      vif.drv_cb.temp <= req.temp;
      vif.drv_cb.temp_valid <= req.temp_valid;
      @(vif.drv_cb);
      vif.drv_cb.temp_valid <= 1'b0;
      if (N>1) repeat (N-1) @(vif.drv_cb);
      seq_item_port.item_done();
    end
  endtask
endclass
