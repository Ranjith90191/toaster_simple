`uvm_analysis_imp_decl(_rst)
`uvm_analysis_imp_decl(_temp)
`uvm_analysis_imp_decl(_tstr)

class toaster_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(toaster_scoreboard)

  uvm_analysis_imp_rst  #(bit, toaster_scoreboard) rst_imp;
  uvm_analysis_imp_temp #(temperature_seq_item, toaster_scoreboard) temp_imp;
  uvm_analysis_imp_tstr #(toaster_seq_item, toaster_scoreboard) tstr_imp;

  typedef enum logic [1:0] {IDLE = 2'd0, TOAST = 2'd1, ERROR = 2'd2} state_e;
  state_e exp_state;
  bit [4:0] btn_q;
  bit hot_q, cur_temp_valid;
  bit [7:0] cur_temp;
  bit bagel_sel, defrost_sel, reheat_sel;
  bit exp_eject, exp_err_led;
  int timer, beep_cnt;
  int pass_cnt, fail_cnt;

  function new(string name = "toaster_scoreboard", uvm_component parent = null);
    super.new(name, parent);
    rst_imp = new("rst_imp", this);
    temp_imp = new("temp_imp", this);
    tstr_imp = new("tstr_imp", this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    reset_model();
  endfunction

  function void reset_model();
    exp_state = IDLE;
    btn_q = '0;
    hot_q = 0;
    bagel_sel = 0;
    defrost_sel = 0;
    reheat_sel = 0;
    exp_eject = 0;
    exp_err_led = 0;
    timer = 0;
    beep_cnt = 0;
  endfunction

  function void write_rst(bit rst_asserted);
    if (rst_asserted) reset_model();
  endfunction

  function void write_temp(temperature_seq_item t);
    cur_temp = t.temp;
    cur_temp_valid = t.temp_valid;
  endfunction

  function void check_outputs(toaster_seq_item tr);
    bit [7:0] exp_out, act_out;
    exp_out = {
      (exp_state == TOAST),
      (exp_state == TOAST) && !bagel_sel,
      (exp_state == TOAST),
      bagel_sel,
      defrost_sel,
      exp_err_led,
      exp_eject,
      (beep_cnt != 0)
    };

    act_out = {
      tr.heater_inner_en,
      tr.heater_outer_en,
      tr.busy_led,
      tr.bagel_led,
      tr.defrost_led,
      tr.err_led,
      tr.eject,
      tr.beep
    };

    if (act_out !== exp_out) begin
      fail_cnt++;
      `uvm_error(get_type_name(), $sformatf("MISMATCH State=%s Exp=%8b Got=%8b", exp_state.name(), exp_out, act_out))
    end else begin
      pass_cnt++;
    end
  endfunction

  function void update_model(toaster_seq_item tr);
    bit [4:0] btn, press;
    bit over_temp;
    int base_time;
    btn = {tr.start, tr.cancel, tr.bagel, tr.defrost, tr.reheat};
    press = btn & ~btn_q;
    btn_q = btn;
    over_temp = (cur_temp_valid && (cur_temp > 250)) || hot_q;
    if (cur_temp_valid) hot_q = (cur_temp > 250);
    exp_eject = 0;
    if (beep_cnt > 0) beep_cnt--;
    if (exp_state == IDLE) begin
      if (press == 5'b10000 && !over_temp) begin
        base_time = ((tr.level == 0) ? 1 : tr.level) * 100;
        timer = reheat_sel ? 150 : (defrost_sel ? base_time + (base_time >> 1) : base_time);
        exp_state = TOAST;
      end else if (press == 5'b00100) begin
        bagel_sel = ~bagel_sel;
      end else if (press == 5'b00010) begin
        defrost_sel = ~defrost_sel;
        reheat_sel  = 0;
      end else if (press == 5'b00001) begin
        reheat_sel  = ~reheat_sel;
        defrost_sel = 0;
      end else if (press == 5'b01000) begin
        {bagel_sel, defrost_sel, reheat_sel} = 3'b000;
      end
    end else if (exp_state == TOAST) begin
      if (over_temp) begin
        exp_state = ERROR;
        exp_eject = 1;
        exp_err_led = 1;
      end else if (press[3]) begin
        exp_state = IDLE;
        exp_eject = 1;
        {bagel_sel, defrost_sel, reheat_sel} = 3'b000;
      end else if (timer <= 1) begin
        exp_state = IDLE;
        exp_eject = 1;
        beep_cnt  = 4;
        {bagel_sel, defrost_sel, reheat_sel} = 3'b000;
      end else begin
        timer--;
      end
    end
  endfunction

  function void write_tstr(toaster_seq_item tr);
    check_outputs(tr);
    update_model(tr);
  endfunction

  function void report_phase(uvm_phase phase);
    `uvm_info(get_type_name(), $sformatf("Scoreboard Summary: PASS=%0d FAIL=%0d", pass_cnt, fail_cnt), UVM_NONE)
  endfunction
endclass
