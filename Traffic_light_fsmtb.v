`timescale 1ns/1ps
module Traffic_light_fsmtb;
 reg clk;
 reg rst;
 wire [1:0]light;

Traffic_light_fsm dut(
    .clk(clk),
    .rst(rst),
    .light(light));
 initial begin
      clk=0;
      forever #5 clk = ~clk;
 end
 initial begin
      rst=1;
      #10;
      rst=0;
  
      #60;
      $finish;
  end
  always @(light)begin
     if(light==2'b00)
        $display("State:Red,%b",light);
     if(light==2'b01)
        $display("State:Yellow,%b",light);
     if(light==2'b11)
        $display("State:Green,%b",light);
  end
endmodule
    
