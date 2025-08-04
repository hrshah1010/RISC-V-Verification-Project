`timescale 1ns/1ps

module cpu_tb;

    logic clk;
    logic reset;

    logic [31:0] instr;
    logic [31:0] readdata;

    logic [31:0] pc;
    logic [31:0] alu_result;
    logic memwrite;
    logic [31:0] writedata;
    logic [31:0] memaddr;

    // Instantiate the CPU
    cpu uut (
        .clk(clk),
        .reset(reset),
        .instr(instr),
        .readdata(readdata),
        .pc(pc),
        .alu_result(alu_result),
        .memwrite(memwrite),
        .writedata(writedata),
        .memaddr(memaddr)
    );

    // Clock generation: 10 ns period
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        // Initialize signals
        reset = 1;
        instr = 32'b0;
        readdata = 32'b0;

        // Release reset after 20 ns
        #20 reset = 0;

        // Feed instructions (example: add x1, x2, x3)
        // R-type format: funct7(31:25), rs2(24:20), rs1(19:15), funct3(14:12), rd(11:7), opcode(6:0)
        // For now, instr is zero, you can later add real instructions.

        #100 $stop;
    end

endmodule