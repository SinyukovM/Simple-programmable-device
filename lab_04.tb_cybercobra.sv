
module lab_04_tb_CYBERcobra();

    CYBERcobra DUT(
    .clk_i(clk),
    .rst_i(rstn),
    .sw_i (sw_i ),
    .out_o(OUT)
    );

    wire [31:0] OUT;
    reg clk;
    reg rstn;
    reg [15:0] sw_i;

    initial clk <= 0;
    always #5 clk = ~clk;

    initial begin
  rstn = 1'b0;
  #10;
  rstn = 1'b1;      // Активируем reset
  #10;              // Ждем 1-2 такта
  rstn = 1'b0;      // Деактивируем reset!
  sw_i = 16'b110001000;
  #10000;
  $display("Test is over");
  $finish;
    #5;
    $display("You're trying to run simulation that has finished. Aborting simulation.");
    $fatal();
    end

endmodule
