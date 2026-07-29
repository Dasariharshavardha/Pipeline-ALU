module tb;

reg clk;
reg reset;
reg [2:0] opcode;
reg [7:0] A, B;
wire [7:0] result;

// Instantiate ALU
pipelined_alu uut(
    .clk(clk),
    .reset(reset),
    .opcode(opcode),
    .A(A),
    .B(B),
    .result(result)
);

// Clock Generation
always #5 clk = ~clk;

initial
begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb);

    clk = 0;
    reset = 1;
    opcode = 0;
    A = 0;
    B = 0;

    #10 reset = 0;

    // Addition
    opcode = 3'b000;
    A = 10;
    B = 5;
    #10;

    // Subtraction
    opcode = 3'b001;
    A = 20;
    B = 8;
    #10;

    // AND
    opcode = 3'b010;
    A = 15;
    B = 9;
    #10;

    // OR
    opcode = 3'b011;
    A = 12;
    B = 3;
    #10;

    // XOR
    opcode = 3'b100;
    A = 7;
    B = 2;
    #10;

    // Multiplication
    opcode = 3'b101;
    A = 4;
    B = 3;
    #10;

    #30;
    $finish;
end

endmodule
