module cpu (
    input clk,
    input reset,

    input [31:0] instr,    // Instruction from memory
    input [31:0] readdata, // Data from memory

    output [31:0] pc,      // Program counter
    output [31:0] alu_result,
    output memwrite,
    output [31:0] writedata, // Data to write to memory
    output [31:0] memaddr    // Memory address for load/store
);

    // Internal signals
    wire [31:0] reg_rs1, reg_rs2;
    wire [4:0] rs1, rs2, rd;
    wire [31:0] imm;
    wire [31:0] alu_in2;
    wire [2:0] alu_ctrl;
    wire regwrite;

    // Program Counter register
    reg [31:0] pc_reg;

    always @(posedge clk or posedge reset) begin
        if (reset)
            pc_reg <= 0;
        else
            pc_reg <= pc_reg + 4;
    end

    assign pc = pc_reg;

    // Decode instruction fields (R-type only example)
    assign rs1 = instr[19:15];
    assign rs2 = instr[24:20];
    assign rd  = instr[11:7];

    // Example immediate (not fully implemented)
    assign imm = 32'd0; // TODO: implement immediate extraction

    // Instantiate Register File
    regfile rf (
        .clk(clk),
        .we(regwrite),
        .ra1(rs1),
        .ra2(rs2),
        .wa(rd),
        .wd(alu_result),
        .rd1(reg_rs1),
        .rd2(reg_rs2)
    );

    // Example ALU control logic (just add)
    assign alu_ctrl = 3'b010; // ADD operation

    // Choose ALU input 2 (register or immediate)
    assign alu_in2 = reg_rs2; // TODO: choose immediate for I-type

    // Instantiate ALU
    alu u_alu (
        .a(reg_rs1),
        .b(alu_in2),
        .alu_ctrl(alu_ctrl),
        .result(alu_result),
        .zero()
    );

    // Memory interface signals
    assign memwrite = 1'b0;      // no memory write yet
    assign writedata = reg_rs2;  // data to write if store
    assign memaddr = alu_result; // address for memory

    // Control signal (register write enable)
    assign regwrite = 1'b1;      // always write back for now

endmodule