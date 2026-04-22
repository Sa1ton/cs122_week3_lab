`timescale 1ns/1ps         // Set tick to 1ns. Set sim resolution to 1ps.

module top_tb;

/** declare tb signals below */
logic clk_tb;
logic btn1_tb, btn2_tb, dip_tb;
logic [6:0] seg7_tb;
logic dp_tb, led1_tb, led2_tb;

/** declare module(s) below */
top dut                    // declare an inst of top called "dut" (device under test)
(
    .clk(clk_tb),
    .btn1(btn1_tb),
    .btn2(btn2_tb),
    .dip_switch(dip_tb),
    .seg7(seg7_tb),
    .dp(dp_tb),
    .led1(led1_tb),
    .led2(led2_tb)
);

localparam CLK_PERIOD = 40; // 25MHz -> 40ns period
always #(CLK_PERIOD/2) clk_tb = ~clk_tb;          // toggle clk_tb every #(CLK_PERIOD/2) ticks

initial begin
    $dumpfile("build/top.vcd"); // intermediate file for waveform generation
    $dumpvars(0, top_tb);       // capture all signals under top_tb
end

initial begin
    /** testbench logic goes below */
    clk_tb <= 1'b0;
    btn1_tb <= 1'b0;
    btn2_tb <= 1'b0;
    dip_tb <= 1'b0;
    #(CLK_PERIOD*10);    // wait some time

    // Test button presses
    btn1_tb <= 1'b1;
    #(CLK_PERIOD*100000000); // long press, but since slow clock, need to wait for slow clock
    // Actually, since slow clock is 1s, but in sim, perhaps adjust.

    // For sim, maybe use faster clock or adjust.

    $finish;
end

endmodule

