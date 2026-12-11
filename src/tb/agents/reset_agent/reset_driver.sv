class reset_driver extends uvm_driver #(reset_seq_item);
  `uvm_component_utils(reset_driver)

  virtual reset_interface vif;

  function new(string name = "reset_driver", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual reset_interface)::get(this, "", "vif", vif)) begin
      `uvm_fatal(get_type_name(), "vif get failed")
    end
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      seq_item_port.get_next_item(req);
      vif.rst_n <= req.rst_n;
      repeat (req.delay) begin
        @(negedge vif.clk);
      end
      seq_item_port.item_done();
    end
  endtask
endclass
