// Design a vending machine controller FSM that dispenses an item after accumulating ₹15 using 5-rupee and 10-rupee coin inputs.

// Code your design here
module v_machine(input clk,rst,coin5,coin10,output reg dispense ,change5);
  
  reg[2:0]state,next_state;
  
  parameter s0=3'b000,
            s5=3'b001,
            s10=3'b010,
            s15=3'b011,
            s20=3'b100;
  always@(posedge clk or posedge rst)
    begin
      if (rst)
        state <=s0;
      else
        state<=next_state;
    end
  always@(*)
    begin
      next_state =state;
      
      case(state)
        s0:begin
          if(coin5 && !coin10)
            next_state=s5;
          else if(coin10 && !coin5)
            next_state =s10;
        end
        s5:begin
          if(coin5 && !coin10)
            next_state=s10;
          else if(coin10 && !coin5)
            next_state =s15;
        end
        s10:begin
          if(coin5 && !coin10)
            next_state=s15;
          else if(coin10 && !coin5)
            next_state=20;
        end
        s15: next_state=s0;
        s20: next_state=s0;
        
        default : next_state =s0;
      endcase
    end
  always @(*)begin
    dispense =0;
    change5  =0;
    
    case (state)
      s15:begin
        dispense =1;
      end
      s20:begin
        dispense =1;
        change5 =1;
      end
      
      default: begin
        dispense =0;
        change5 =0;
      end
    endcase
  end
endmodule 



 