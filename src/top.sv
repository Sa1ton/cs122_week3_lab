`include "clock_div.sv"
`include "duty_cycle.sv"
`include "decoder.sv"
`include "pwm_gen.sv"
module top (
    /** Input Ports */
    input logic clk,
    input logic btn1,
    input logic btn2,
    input logic dip_switch,
    /** Output Ports */
    output logic [6:0] seg7,
    output logic dp,
    output logic led1,
    output logic led2
);

/** Logic */
    wire slow_clk;
    clock_divider cd (
        .clk(clk),
        .rst(1'b0),
        .led(slow_clk) 
    );
    logic [3:0] duty_val1, duty_val2;
    duty_cycle_sm counter_sm1 (
        .clk(slow_clk),
        .in(btn1),
        .out(duty_val1)
    );
    duty_cycle_sm counter_sm2 (
        .clk(slow_clk),
        .in(btn2),
        .out(duty_val2)
    );
    logic [3:0] display_val;
    logic dp_val;
    always_comb begin
        if (dip_switch) begin
            display_val = duty_val2;
            dp_val = 1'b1;
        end else begin
            display_val = duty_val1;
            dp_val = 1'b0;
        end
    end
    assign dp = dp_val;
    decoder hex_display (
        .bcd(display_val),
        .seg7(seg7)
    );
    pwm_gen led_dimmer1 (
        .clk(clk),
        .duty_cycle(duty_val1),
        .led_pwm(led1)
    );
    pwm_gen led_dimmer2 (
        .clk(clk),
        .duty_cycle(duty_val2),
        .led_pwm(led2)
    );
endmodule