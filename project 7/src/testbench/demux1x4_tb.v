`timescale 1ns/1ps

module demux1x4_tb;

reg in;
reg [1:0] sel;

wire y0;
wire y1;
wire y2;
wire y3;

demux1x4 uut (
    .in(in),
    .sel(sel),
    .y0(y0),
    .y1(y1),
    .y2(y2),
    .y3(y3)
);

initial begin
    $dumpfile("demux.vcd");
    $dumpvars(0, demux1x4_tb);

    $display("----------------------------------------------");
    $display("Time\tIn\tSel\tY0 Y1 Y2 Y3");
    $display("----------------------------------------------");

    in = 1'b1;

    sel = 2'b00; #10;
    sel = 2'b01; #10;
    sel = 2'b10; #10;
    sel = 2'b11; #10;

    in = 1'b0;

    sel = 2'b00; #10;
    sel = 2'b01; #10;
    sel = 2'b10; #10;
    sel = 2'b11; #10;

    $finish;
end

initial
    $monitor("%0t\t%b\t%b\t%b  %b  %b  %b",
             $time, in, sel, y0, y1, y2, y3);

endmodule