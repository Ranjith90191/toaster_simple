class reset_seq extends uvm_sequence #(reset_seq_item);
  `uvm_object_utils(reset_seq)

  function new(string name = "reset_seq");
    super.new(name);
  endfunction

  task body();
    reset_seq_item req;
    req = reset_seq_item::type_id::create("req");
    start_item(req);
    req.rst_n = 1'b0;
    req.delay = 4'd5;
    finish_item(req);
    req = reset_seq_item::type_id::create("req");
    start_item(req);
    req.rst_n = 1'b1;
    req.delay = 4'd2;
    finish_item(req);
  endtask
endclass
