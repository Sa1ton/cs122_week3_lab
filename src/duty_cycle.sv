module duty_cycle_sm (
    input logic clk,
    input logic in,
    output logic [3:0] out=0
);
    logic in_prev;
   always_ff @(posedge clk) begin
        in_prev <= in;
        if (in && !in_prev) begin
            if (out >= 10) out <= 0;
            else out <= out + 1;
        end
    end
endmodule