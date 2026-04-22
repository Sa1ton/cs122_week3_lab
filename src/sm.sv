module stateMachine(
    input logic clk,
    input logic in, 
    output logic out 
); 
    typedef enum logic[3:0] { START, S0, S1 } state_t;

    state_t state= START; 

    always_ff @( posedge clk ) begin 
        case(state)
        START:state=S0; 
        S1:state=state_t'(in?S0:S1); 
        S2:state=state_t'(in?S1:S0); 
        default:state=START; 
        endcase
    end
    always_comb begin
        case(state)
        START:out=0; 
        S0: out=0; 
        S1: out=1; 
        default:out=0;
        endcase
    end 

endmodule