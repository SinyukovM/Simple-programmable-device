`timescale 1ns / 1ps

module alu (
  input  logic [31:0]  a_i,
  input  logic [31:0]  b_i,
  input  logic [4:0]   alu_op_i,
  output logic         flag_o,
  output logic [31:0]  result_o
);

  import alu_opcodes_pkg::*;    // импорт параметров, содержащих
                                // коды операций для АЛУ
  logic [31:0] fulladder_result;

  fulladder32 adder(
    .a_i(a_i),
    .b_i(b_i),
    .carry_i(1'b0),
    .sum_o(fulladder_result),
    .carry_o()
  );

  always_comb begin 
    case(alu_op_i)
      ALU_ADD:  result_o = fulladder_result;
      ALU_SUB:  result_o = a_i - b_i;
      ALU_SLL:  result_o = a_i << b_i[4:0];  // Ограничиваем сдвиг 5 битами
      ALU_SLTS: result_o = ($signed(a_i) < $signed(b_i));
      ALU_SLTU: result_o = (a_i < b_i);  // Исправлено result_0 на result_o
      ALU_XOR:  result_o = a_i ^ b_i;        // Исправлено result_0 на result_o
      ALU_SRL:  result_o = a_i >> b_i[4:0];  // Исправлено result_0 и ограничение сдвига
      ALU_SRA:  result_o = $signed(a_i) >>> b_i[4:0]; // Исправлено result_0 и добавлен $signed
      ALU_OR:   result_o = a_i | b_i;        // Исправлено result_0
      ALU_AND:  result_o = a_i & b_i;        // Исправлено result_0
      default:  result_o = 32'h0;            // Исправлено result_0
    endcase
  end

  always_comb begin
    case(alu_op_i)
      ALU_EQ:  flag_o = (a_i == b_i);
      ALU_NE:  flag_o = (a_i != b_i);
      ALU_LTS: flag_o = ($signed(a_i) < $signed(b_i));
      ALU_GES: flag_o = ($signed(a_i) >= $signed(b_i));
      ALU_LTU: flag_o = (a_i < b_i);
      ALU_GEU: flag_o = (a_i >= b_i);
      default: flag_o = 1'b0;
    endcase
  end 
endmodule