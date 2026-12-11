class toaster_seq extends uvm_sequence #(toaster_seq_item);
  `uvm_object_utils(toaster_seq)

  function new(string name = "toaster_seq");
    super.new(name);
  endfunction

  task press_btn(bit start = 0, bit cancel = 0, bit bagel = 0, bit defrost = 0, bit reheat = 0, bit [2:0] level = 1, bit wait_done = 0);
    toaster_seq_item req;
    req = toaster_seq_item::type_id::create("req");
    start_item(req);
    req.start = start;
    req.cancel = cancel;
    req.bagel = bagel;
    req.defrost = defrost;
    req.reheat = reheat;
    req.level = level;
    req.need_wait = wait_done;
    finish_item(req);

    req = toaster_seq_item::type_id::create("req");
    start_item(req);
    req.start = 0;
    req.cancel = 0;
    req.bagel = 0;
    req.defrost = 0;
    req.reheat = 0;
    req.level = level;
    req.need_wait = 0;
    finish_item(req);
  endtask

  task body();
    press_btn(.bagel(1), .defrost(1));
    press_btn(.bagel(1));
    press_btn(.cancel(1));
    press_btn(.start(1), .level(3'd0), .wait_done(1));
    press_btn(.start(1), .level(3'd3), .wait_done(1));
    press_btn(.bagel(1));
    press_btn(.start(1), .level(3'd2), .wait_done(1));
    press_btn(.defrost(1));
    press_btn(.start(1), .level(3'd2), .wait_done(1));
    press_btn(.bagel(1));
    press_btn(.defrost(1));
    press_btn(.start(1), .level(3'd4), .wait_done(1));
    press_btn(.reheat(1));
    press_btn(.start(1), .level(3'd5), .wait_done(1));
    press_btn(.bagel(1));
    press_btn(.reheat(1));
    press_btn(.start(1), .level(3'd6), .wait_done(1));
    press_btn(.defrost(1));
    press_btn(.reheat(1));
    press_btn(.start(1), .level(3'd7), .wait_done(1));
  endtask
endclass
