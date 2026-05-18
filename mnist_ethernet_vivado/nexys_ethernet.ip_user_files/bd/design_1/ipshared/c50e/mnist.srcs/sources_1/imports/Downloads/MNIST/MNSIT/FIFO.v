module FIFO #(
    parameter DW=8,
    parameter AW= 5,
    parameter DEPTH=32
)(
    input [DW-1:0] d_in,
    input clk,
    input rst_n,
    input wr_en,
    input rd_en,
    output reg [DW-1:0] d_out
);
    
    reg [AW-1:0] waddr,raddr;
    (* RAM_STYLE = "BLOCK" *)
    reg [DW-1:0] mem [0:DEPTH-1];
    
    always @(posedge clk) begin
        if(wr_en)
            mem[waddr] <= d_in;
        if(rd_en)
            d_out <= mem[raddr];
        else
            d_out <= 0;
    end
   
   always @ (posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        waddr<=0;
        raddr<=0;
    end
    else begin
        if(rd_en)
            raddr<=raddr+1;
        else
            raddr<=raddr;
        if(wr_en)
            waddr<=waddr+1;
        else
            waddr<=waddr;                        
    end
   end

endmodule 