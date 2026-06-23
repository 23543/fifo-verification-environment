`timescale 1ns/1ps

module fifo_tb;

reg clk;
reg rst_n;

reg wr_en;
reg rd_en;

reg [7:0] data_in;

wire [7:0] data_out;

wire full;
wire empty;

wire overflow;
wire underflow;
reg [7:0] expected_data;

fifo dut (
    .clk(clk),
    .rst_n(rst_n),

    .wr_en(wr_en),
    .rd_en(rd_en),

    .data_in(data_in),

    .data_out(data_out),

    .full(full),
    .empty(empty),

    .overflow(overflow),
    .underflow(underflow)
);
task write_fifo;
input [7:0] data;
begin

    @(posedge clk);

    data_in = data;
    wr_en = 1;

    @(posedge clk);

    wr_en = 0;

end
endtask

task read_fifo;
begin

    @(posedge clk);

    rd_en = 1;

    @(posedge clk);

    rd_en = 0;

end
endtask

initial
begin
    clk = 0;

    forever #5 clk = ~clk;
end

initial
begin
    rst_n = 0;

    wr_en = 0;
    rd_en = 0;

    data_in = 0;

    #20;

    rst_n = 1;
end

initial
begin
    $dumpfile("waves/fifo_wave.vcd");
    $dumpvars(0, fifo_tb);
end

initial
begin
    #25;

    if(empty == 1 && full == 0)
        $display("RESET TEST PASSED");
    else
        $display("RESET TEST FAILED");
end

initial
begin
    #30;

    write_fifo(8'hA5);

    if(empty == 0)
        $display("WRITE TEST PASSED");
    else
        $display("WRITE TEST FAILED");
end

initial
begin
    #60;

    rd_en = 1;

    #10;

    rd_en = 0;

    #10;

   expected_data = 8'hA5;

if(data_out == expected_data)
    $display("READ TEST PASSED");
else
begin
    $display("READ TEST FAILED");
    $display("Expected = %h", expected_data);
    $display("Actual   = %h", data_out);
end 
end
initial
begin
    #90;

    rd_en = 1;

    #10;

    rd_en = 0;

    if(underflow)
        $display("UNDERFLOW TEST PASSED");
    else
        $display("UNDERFLOW TEST FAILED");
end

initial
begin
    #120;

    repeat(16)
    begin
        data_in = 8'h55;
        wr_en = 1;

        #10;

        wr_en = 0;

        #10;
    end


    

    data_in = 8'hAA;
    wr_en = 1;

    #10;

    wr_en = 0;

   if(full == 1)
    $display("FULL FLAG TEST PASSED");
else
    $display("FULL FLAG TEST FAILED");

wr_en = 1;
data_in = 8'hAA;

@(posedge clk);

if(overflow == 1)
    $display("OVERFLOW TEST PASSED");
else
    $display("OVERFLOW TEST FAILED");

wr_en = 0;
end

initial
begin
    #650;
$display(" ");
$display("COVERAGE REPORT");
$display("FULL HIT      = %0d", full_hit);
$display("EMPTY HIT     = %0d", empty_hit);
$display("OVERFLOW HIT  = %0d", overflow_hit);
$display("UNDERFLOW HIT = %0d", underflow_hit);
$display(" ");
    $display("SIMULATION FINISHED");

    $finish;
end

always @(posedge clk)
begin
    if(full && wr_en)
        $display("ASSERTION: WRITE ON FULL FIFO");

    if(empty && rd_en)
        $display("ASSERTION: READ ON EMPTY FIFO");
end

integer full_hit;
integer empty_hit;
integer overflow_hit;
integer underflow_hit;

always @(posedge clk)
begin
    if(full)
        full_hit = 1;

    if(empty)
        empty_hit = 1;

    if(overflow)
        overflow_hit = 1;

    if(underflow)
        underflow_hit = 1;
end

endmodule