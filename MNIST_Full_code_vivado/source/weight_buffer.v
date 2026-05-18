module Buffer#(
    parameter DW= 16,
    parameter DEPTH = 9,
    parameter AW=$clog2(DEPTH)
)(
    input clk, 
    input [DW-1:0] d_in,
    input [AW-1:0] addr,
    input w_en, r_en,
    output [DW-1:0] d_out
    );
    
    reg [DW-1:0] rd_data;
    
    (* RAM_STYLE = "BLOCK" *)
    reg [DW-1:0] mem [0:DEPTH-1];
    
    always @(posedge clk) begin
        if(w_en)
            mem[addr] <= d_in;
        if(r_en)
            rd_data <= mem[addr];
        else
            rd_data <= 0;
    end
    assign d_out = rd_data;
    
endmodule