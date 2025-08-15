iverilog -g2012 -o sim CYBERcobra.sv lab_04.tb_cybercobra.sv imem.sv register_file.sv alu.sv fulladder32.sv memory_pkg.sv alu_opcodes_pkg.sv
vvp sim