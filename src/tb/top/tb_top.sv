`timescale 1ns/1ps

module tb_top;
  import uvm_pkg::*;
  import toaster_tb_pkg::*;

  logic clk;

  initial begin
    clk = 1'b0;
    forever #5ns clk = ~clk;
  end

  reset_interface rst_if(clk);
  temperature_interface temp_if(clk);
  toaster_interface tstr_if(clk);

  assign tstr_if.rst_n = rst_if.rst_n;

  toaster_ctrl #(
    .T_UNIT (100),
    .T_REHEAT (150),
    .TEMP_LIMIT (250),
    .BEEP_LEN (4)
  ) dut (
    .clk (clk),
    .rst_n (rst_if.rst_n),
    .start (tstr_if.start),
    .cancel (tstr_if.cancel),
    .bagel (tstr_if.bagel),
    .defrost (tstr_if.defrost),
    .reheat (tstr_if.reheat),
    .level (tstr_if.level),
    .temp (temp_if.temp),
    .temp_valid (temp_if.temp_valid),
    .heater_outer_en (tstr_if.heater_outer_en),
    .heater_inner_en (tstr_if.heater_inner_en),
    .eject (tstr_if.eject),
    .busy_led (tstr_if.busy_led),
    .bagel_led (tstr_if.bagel_led),
    .defrost_led (tstr_if.defrost_led),
    .err_led (tstr_if.err_led),
    .beep (tstr_if.beep)
  );

  initial begin
    uvm_config_db#(virtual reset_interface)::set(null, "*", "vif", rst_if);
    uvm_config_db#(virtual temperature_interface)::set(null, "*", "vif", temp_if);
    uvm_config_db#(virtual toaster_interface)::set(null, "*", "vif", tstr_if);

    run_test("toaster_full_test");
  end
endmodule
