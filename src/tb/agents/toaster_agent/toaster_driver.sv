class toaster_driver extends uvm_driver #(toaster_seq_item);
  `uvm_component_utils(toaster_driver)

  virtual toaster_interface vif;

  function new(string name = "toaster_driver", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual toaster_interface)::get(this, "", "vif", vif)) begin
      `uvm_fatal(get_type_name(), "vif get failed")
    end
  endfunction

  task run_phase(uvm_phase phase);
    bit done = 1;
    vif.start <= 1'b0;
    vif.cancel <= 1'b0;
    vif.bagel <= 1'b0;
    vif.defrost <= 1'b0;
    vif.reheat <= 1'b0;
    vif.level <= 3'd0;

    forever begin
      fork
        forever begin
          seq_item_port.get_next_item(req);
          done = 0;
          @(vif.drv_cb);
          vif.drv_cb.start <= req.start;
          vif.drv_cb.cancel <= req.cancel;
          vif.drv_cb.defrost <= req.defrost;
          vif.drv_cb.bagel <= req.bagel;
          vif.drv_cb.reheat <= req.reheat;
          vif.drv_cb.level <= req.level;
          if (req.need_wait) begin
            @(vif.drv_cb);
            do @(vif.drv_cb); while (vif.drv_cb.busy_led);
          end
          seq_item_port.item_done();
          done = 1;
        end
        begin
          @(negedge vif.rst_n);
        end
      join_any
      `uvm_info(get_type_name(), "reset asserted", UVM_FULL)
      disable fork;
      vif.start <= 1'b0;
      vif.cancel <= 1'b0;
      vif.bagel <= 1'b0;
      vif.defrost <= 1'b0;
      vif.reheat <= 1'b0;
      vif.level <= 3'd0;
      if (!done) begin
        seq_item_port.item_done();
        done = 1;
      end
      @(posedge vif.rst_n);
      `uvm_info(get_type_name(), "reset deasserted", UVM_FULL)
    end
  endtask
endclass
