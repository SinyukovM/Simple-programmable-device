`timescale 1ns / 1ps

module fulladder(
  input  logic a_i,
  input  logic b_i,
  input  logic carry_i,
  output logic sum_o,
  output logic carry_o
);
  
  assign sum_o = a_i ^ b_i ^ carry_i;
  assign carry_o = (a_i & b_i) | (a_i & carry_i) | (b_i & carry_i);

endmodule


module fulladder4(
  input  logic [3:0] a_i,
  input  logic [3:0] b_i,
  input  logic       carry_i,
  output logic [3:0] sum_o,
  output logic       carry_o
);

  logic c_1, c_2, c_3;

  fulladder fulladder_0(
    .a_i(a_i[0]),
    .b_i(b_i[0]),
    .carry_i(carry_i),
    .sum_o(sum_o[0]),
    .carry_o(c_1)
  );

  fulladder fulladder_1(
    .a_i(a_i[1]),
    .b_i(b_i[1]),
    .carry_i(c_1),
    .sum_o(sum_o[1]),
    .carry_o(c_2)
  );

  fulladder fulladder_2(
    .a_i(a_i[2]),
    .b_i(b_i[2]),
    .carry_i(c_2),
    .sum_o(sum_o[2]),
    .carry_o(c_3)
  );

  fulladder fulladder_3(
    .a_i(a_i[3]),
    .b_i(b_i[3]),
    .carry_i(c_3),
    .sum_o(sum_o[3]),
    .carry_o(carry_o)
  );
endmodule

module fulladder32(
    input  logic [31:0] a_i,
    input  logic [31:0] b_i,
    input  logic        carry_i,
    output logic [31:0] sum_o,
    output logic        carry_o
);

    // Временные сигналы для переносов между 4-разрядными сумматорами
    logic [7:0] c;  // 8 переносов (7 внутренних + 1 выходной)

    // Первый 4-разрядный сумматор (биты 3:0)
    fulladder4 fulladder4_0(
        .a_i(a_i[3:0]),
        .b_i(b_i[3:0]),
        .carry_i(carry_i),
        .sum_o(sum_o[3:0]),
        .carry_o(c[0])
    );

    // Второй 4-разрядный сумматор (биты 7:4)
    fulladder4 fulladder4_1(
        .a_i(a_i[7:4]),
        .b_i(b_i[7:4]),
        .carry_i(c[0]),
        .sum_o(sum_o[7:4]),
        .carry_o(c[1])
    );

    // Третий 4-разрядный сумматор (биты 11:8)
    fulladder4 fulladder4_2(
        .a_i(a_i[11:8]),
        .b_i(b_i[11:8]),
        .carry_i(c[1]),
        .sum_o(sum_o[11:8]),
        .carry_o(c[2])
    );

    // Четвертый 4-разрядный сумматор (биты 15:12)
    fulladder4 fulladder4_3(
        .a_i(a_i[15:12]),
        .b_i(b_i[15:12]),
        .carry_i(c[2]),
        .sum_o(sum_o[15:12]),
        .carry_o(c[3])
    );

    // Пятый 4-разрядный сумматор (биты 19:16)
    fulladder4 fulladder4_4(
        .a_i(a_i[19:16]),
        .b_i(b_i[19:16]),
        .carry_i(c[3]),
        .sum_o(sum_o[19:16]),
        .carry_o(c[4])
    );

    // Шестой 4-разрядный сумматор (биты 23:20)
    fulladder4 fulladder4_5(
        .a_i(a_i[23:20]),
        .b_i(b_i[23:20]),
        .carry_i(c[4]),
        .sum_o(sum_o[23:20]),
        .carry_o(c[5])
    );

    // Седьмой 4-разрядный сумматор (биты 27:24)
    fulladder4 fulladder4_6(
        .a_i(a_i[27:24]),
        .b_i(b_i[27:24]),
        .carry_i(c[5]),
        .sum_o(sum_o[27:24]),
        .carry_o(c[6])
    );

    // Восьмой 4-разрядный сумматор (биты 31:28)
    fulladder4 fulladder4_7(
        .a_i(a_i[31:28]),
        .b_i(b_i[31:28]),
        .carry_i(c[6]),
        .sum_o(sum_o[31:28]),
        .carry_o(carry_o)  // Выходной перенос
    );
endmodule