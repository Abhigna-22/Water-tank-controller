module top_module (
    input clk,
    input reset,
    input [3:1] s,
    output fr3,
    output fr2,
    output fr1,
    output dfr
); 
    
    parameter D=3'b000,C=3'b001,B=3'b010,A=3'b011;
    parameter C_d=3'b100,B_d=3'b101,A_d=3'b110;
    reg [2:0]state,next_state;
    parameter ZA=3'b111,
    		  ZB=3'b011,
    		  ZC=3'b001,
    		  ZD=3'b000;
    
    always@(posedge clk)begin
        if(reset) state<=D;
        else state<=next_state;
    end
    always@(*)begin
        case(state)
            D: case(s)
               ZC:next_state=C;
               ZB:next_state=B;
               ZA:next_state=A;
               ZD:next_state=D;
                default next_state=state;
            endcase
            C: case(s)
               ZC:next_state=C;
               ZB:next_state=B;
               ZA:next_state=A;
               ZD:next_state=D;
                default next_state=state;
            endcase
            B: case(s)
                ZB:next_state=B;
                ZA:next_state=A;
                ZC:next_state=C_d;
                ZD:next_state=D;
                default next_state=state;
            endcase
            A: case(s)
				ZA:next_state=A;
                ZB:next_state=B_d;
                ZC:next_state=C_d;
                ZD:next_state=D;
                default next_state=state;
            endcase
            B_d:case(s)
                ZA:next_state=A;
                ZB:next_state=B_d; //error is happening here
                ZC:next_state=C_d; 
                ZD:next_state=D;
                default next_state=state;
            endcase
            C_d:case(s)
                ZA:next_state=A;
                ZB:next_state=B;
                ZD:next_state=D;
                ZC:next_state=C_d;
                default next_state=state;
            endcase
           
        endcase
    end
    always@(*)begin
        case(state)
            A: begin fr3=0;fr2=0;fr1=0;dfr=0; end
            B:begin fr3=0;fr2=0;fr1=1;dfr=0;end
            C:begin fr3=0;fr2=1;fr1=1;dfr=0;end
            D:begin fr3=1;fr2=1;fr1=1;dfr=1;end
            B_d:begin fr3=0;fr2=0;fr1=1;dfr=1;end
            C_d:begin fr3=0;fr2=1;fr1=1;dfr=1;end
        endcase
    end
    
endmodule
