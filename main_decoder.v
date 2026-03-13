module main_decoder(
    op,zero,PCSrc,ResultSrc,RegWrite,ALUSrc,ImmSrc,MemWrite,ALUControl,ALUOp
);

input [6:0] op;
input zero; 
output reg PCSrc,ResultSrc,RegWrite,ALUSrc,MemWrite;
output reg [1:0] ImmSrc , ALUOp;
output reg [2:0] ALUControl;

wire branch
assign RegWrite = (op == 7'b0110011) || (op == 7'b0000011) || (op == 7'b0010011) ? 1'b1 : 1'b0;

assign ALUSrc = (op == 7'b0000011) || (op == 7'b0010011) ? 1'b1 : 1'b0;

assign ResultSrc = (op == 7'b0000011) ? 1'b1 : 1'b0;
assign MemWrite = (op == 7'b0100011) ? 1'b1 : 1'b0;

assign branch = (op == 7'b1100011) ? 1'b1 : 1'b0;

assign ImmSrc = (op == 7'b0000011) ? 2'b00 : 
                (op == 7'b0010011) ? 2'b01 : 
                (op == 7'b0100011) ? 2'b10 : 
                (op == 7'b1100011) ? 2'b11 : 2'b00;

assign ALUOp = (op == 7'b0110011) ? 2'b10 : 
                (op == 7'b0000011) || (op == 7'b0010011) ? 2'b00 : 
                (op == 7'b1100011) ? 2'b01 : 2'b00;

assign PCSrc = branch && zero;

endmodule