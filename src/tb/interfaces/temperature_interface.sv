interface temperature_interface(input logic clk);
  logic [7:0] temp;
  logic temp_valid;

  clocking drv_cb @(posedge clk);
    output temp, temp_valid;
  endclocking

  clocking mon_cb @(posedge clk);
    default input #1step;
    input temp, temp_valid;
  endclocking
endinterface
