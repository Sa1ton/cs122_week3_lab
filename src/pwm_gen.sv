module pwm_gen (
    input logic clk,
    input logic [3:0] duty_cycle,
    output logic led_pwm
);
    logic [3:0] count = 0;
    always_ff @(posedge clk) begin
        if (count >= 9) count <= 0;
        else count <= count + 1;
    end
    assign led_pwm = ~(count < duty_cycle);
endmodule