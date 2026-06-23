module fifo #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH = 16
)(
    input clk,
    input rst_n,

    input wr_en,
    input rd_en,

    input [DATA_WIDTH-1:0] data_in,

    output reg [DATA_WIDTH-1:0] data_out,

    output full,
    output empty,

    output reg overflow,
    output reg underflow
);

localparam PTR_WIDTH = 4;

reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];

reg [PTR_WIDTH-1:0] wr_ptr;
reg [PTR_WIDTH-1:0] rd_ptr;

reg [PTR_WIDTH:0] count;

assign full  = (count == DEPTH);
assign empty = (count == 0);

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        wr_ptr <= 0;
        rd_ptr <= 0;
        count <= 0;
        data_out <= 0;
        overflow <= 0;
        underflow <= 0;
    end
    else
    begin
        overflow <= 0;
        underflow <= 0;

        if(wr_en && !full)
        begin
            mem[wr_ptr] <= data_in;
            wr_ptr <= wr_ptr + 1;
        end

        if(wr_en && full)
        begin
            overflow <= 1;
        end

        if(rd_en && !empty)
        begin
            data_out <= mem[rd_ptr];
            rd_ptr <= rd_ptr + 1;
        end

        if(rd_en && empty)
        begin
            underflow <= 1;
        end

        if(wr_en && !full && !(rd_en && !empty))
        begin
            count <= count + 1;
        end

        if(rd_en && !empty && !(wr_en && !full))
        begin
            count <= count - 1;
        end
    end
end

endmodule
