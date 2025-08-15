`timescale 1ns / 1ps

module CYBERcobra (
  input  logic         clk_i,
  input  logic         rst_i,
  input  logic [15:0]  sw_i,
  output logic [31:0]  out_o
);
  
  logic [31:0] PC_reg;
  logic [31:0] PC_in;
  logic [31:0] instruction;
  logic [1:0] WS;
  logic [22:0] const_1;
  logic [31:0] const_se;
  logic [4:0] alu_op;
  logic [4:0] RA1;
  logic [4:0] RA2;
  logic [4:0] WA;
  logic [31:0] sw_i_se;
  logic [31:0] WD_i;
  logic [31:0] alu_out;
  logic [31:0] alu_in2;
  logic [9:0] inst;
  logic [31:0] inst_se;
  logic [31:0] mult2_out;
  logic control;
  logic flag;
  logic WE_i;
  logic J;
  logic B;

  // Конкатенация инструкции
  assign WS         = instruction[29:28];
  assign const_1    = instruction[27:5];
  assign alu_op     = instruction[27:23];
  assign J          = instruction[31];
  assign B          = instruction[30];
  assign RA1        = instruction[22:18];
  assign RA2        = instruction[17:13];
  assign WA         = instruction[4:0];
  assign inst       = {instruction[12:5], 2'b00};

  assign const_se = { {9{const_1[27]}}, const_1};
  assign sw_i_se  = { {16{sw_i[15]}}, sw_i};
  assign inst_se  = { {22{inst[12]}}, inst};
  assign WE_i     = ~(J | B);
  assign control = J | (B & flag);

  // Память инструкции
  imem instruction_memory(
    .read_addr_i(PC_reg),
    .read_data_o(instruction)
  );

  // Регистровый файл
  register_file reg_file(
    .clk_i(clk_i),
    .write_enable_i(WE_i),
    .write_addr_i(WA),
    .read_addr1_i(RA1),
    .read_addr2_i(RA2),
    .write_data_i(WD_i),
    .read_data1_o(out_o),
    .read_data2_o(alu_in2)
  );

  // АЛУ
  alu alu_module(
    .a_i(out_o),
    .b_i(alu_in2),
    .alu_op_i(alu_op),
    .flag_o(flag),
    .result_o(alu_out)
  );

  // 32-х битный сумматор
  fulladder32 adder(
    .a_i(mult2_out),
    .b_i(PC_reg),
    .carry_i(1'b0),
    .sum_o(PC_in),
    .carry_o()
  );

  // Регистр PC
  always_ff @(posedge clk_i) begin
    if(~rst_i) begin
      PC_reg <= 32'b0;
    end else begin 
      PC_reg <= PC_in;
    end
  end


  // Мультиплексор 4:1 в WD reg_file
  always_comb begin 
    case(WS)
      2'b00: WD_i = const_se;
      2'b01: WD_i = alu_out;
      2'b10: WD_i = sw_i_se;
      2'b11: WD_i = 32'd0;
    endcase
  end

  // Мультиплексор 2:1 в реализации счётчика
  always_comb begin
    case(control)
      1'b0: mult2_out = 32'd4;
      1'b1: mult2_out = inst_se;
    endcase
  end

endmodule