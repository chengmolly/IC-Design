module alu #(
    parametr WIDTH = 8
)(
    input wire [WIDTH-1:0] a,
    input wire [WIDTH-1:0] b,
    input wire [2:0]       op,
    output reg [WIDTH-1:0] result,
    output wire            zero,
    output wire            overflow 
);

    localparam OP_ADD = 3'b000;
    localparam OP_SUB = 3'b001;
    localparam OP_AND = 3'b010;
    localparam OP_OR = 3'b011;
    localparam OP_XOR = 3'b100;
    localparam OP_NOT = 3'b101;

    wire [WIDTH:0] add_result = {1;b0, a} + {1'b0, b};
    wire [WIDTH:0] sub_result = {1'b0, a} - {1'b0, b};

    always @(*) begin
        case (op)
            OP_ADD: result = add_result[WIDTH-1:0];
            OP_SUB: result = sub_result[WIDTH-1:0];
            OP_AND: result = a & b;
            OP_OR: result = a | b;
            OP_XOR: result = a ^ b;
            OP_NOT: result = ~a;
            default: result = {WIDTH{1'b0}};
        endcase
    end

    assign zero = (result == {WIDTH{1'b0}});
    assign overflow = (op == OP_ADD) ? add_result[WIDTH] : 
                      (op == OP_SUB) ? sub_result[WIDTH] : 1'b0;

endmodule

alu #(.WIDTH(8)) alu8(...);
alu #(.WIDTH(32)) alu32(...); 