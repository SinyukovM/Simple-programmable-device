`timescale 1ns / 1ps

module register_file(
  input  logic        clk_i,
  input  logic        write_enable_i,
  input  logic [4:0]  write_addr_i,
  input  logic [4:0]  read_addr1_i,
  input  logic [4:0]  read_addr2_i,
  input  logic [31:0] write_data_i,
  output logic [31:0] read_data1_o,
  output logic [31:0] read_data2_o
);
  
  logic [31:0] rf_mem [31:0];  // 32 регистра x 32 бита

  // Чтение с порта 1
  always_comb begin 
    if (read_addr1_i == 5'b0)
      read_data1_o = 32'b0;  // Всегда 0 для адреса 0
    else
      read_data1_o = rf_mem[read_addr1_i];  // Асинхронное чтение
  end

  // Чтение с порта 2
  always_comb begin 
    if (read_addr2_i == 5'b0)
      read_data2_o = 32'b0;  // Всегда 0 для адреса 0
    else
      read_data2_o = rf_mem[read_addr2_i];  // Асинхронное чтение
  end
 
  // Синхронная запись
  always_ff @(posedge clk_i) begin
  if (write_enable_i && write_addr_i != 5'b0) begin
    rf_mem[write_addr_i] <= write_data_i;
  end
end
endmodule
  
