`timescale 1ns/1ps
module Traffic_light_fsm(
  input clk,
  input rst,
  output reg [1:0]light);

  always @ (posedge clk or posedge rst)begin
       if(rst)begin
          light<=2'b00;
       end
       else begin
          case(light)
            2'b11:light<=2'b01;
            2'b00:light<=2'b11;
            2'b01:light<=2'b00;
            default:light<=2'b00; 
          endcase
       end
  end
endmodule    
       


