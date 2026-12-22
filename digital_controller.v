`timescale 1ns / 1ps
module digital_controller(
    input A,
    input B,
    input C,
    input D,
    output Y
  );   
     assign Y =~A&B&C&D;
endmodule
