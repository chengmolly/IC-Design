module counter_8bit(
    input wire       clk,
    input wire       rst_n,
    input wire       en,
    input wire       load,
    input wire [7:0] load_val,
    output reg [7:0] count,
    output wire      overflow
);
    wire [7:0] next_count;

    assign overflow = (count == 8'hFF) && en;

    assign next_count = load ? load_val :
                        (count == 8'hFF) ? 8'h00 :
                        count + 1;

    always @(posedge clk or negedge rst_n)
    begin
      if (!rst_n)
        count <= 8'h00;
        else if (en)
        count <= next_count;
    end
    
endmodule
