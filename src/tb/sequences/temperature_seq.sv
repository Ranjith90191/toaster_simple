class temperature_seq extends uvm_sequence #(temperature_seq_item);
  `uvm_object_utils(temperature_seq)

  function new(string name = "temperature_seq");
    super.new(name);
  endfunction

  task body();
    temperature_seq_item req;
    repeat (500) begin
      req = temperature_seq_item::type_id::create("req");
      start_item(req);
      if (!req.randomize() with {
        temp_valid == 1'b1;
      }) `uvm_error(get_type_name(), "Temp randomization failed")
      finish_item(req);
    end
  endtask
endclass
