module stateMachine(
    input logic clk,
    input logic in, 
    output logic [3:0]out 
); 
    typedef enum logic[3:0] { START, S0, S1, S2, S3, S4, S5, S6, S7, S8, S9 } state_t;

    state_t state= START; 

    always_ff @( posedge clk ) begin 
        case(state)
        START:state=S0; 
        S0:state=state_t'(in?S0:S1); 
        S1:state=state_t'(in?S1:S2); 
        S2:state=state_t'(in?S2:S3); 
        S3:state=state_t'(in?S3:S4); 
        S4:state=state_t'(in?S4:S5); 
        S5:state=state_t'(in?S5:S6); 
        S6:state=state_t'(in?S6:S7); 
        S7:state=state_t'(in?S7:S8); 
        S8:state=state_t'(in?S8:S9); 
        S9:state=state_t'(in?S9:S0);
        default:state=START; 
        endcase
    end
    always_comb begin
        case(state)
        START:out=0; 
        S0: out=0; 
        S1: out=1;
        S2: out=2; 
        S3: out=3; 
        S4: out=4; 
        S5: out=5; 
        S6: out=6; 
        S7: out=7; 
        S8: out=8; 
        S9: out=9;  
        default:out=0;
        endcase
    end 

endmodule