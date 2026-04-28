//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);

    wire [5:0] Q, D, diff, Cout;
    wire zero;

    // 0 in binary
    assign zero = ~Q[5] & ~Q[4] & ~Q[3] & ~Q[2] & ~Q[1] & ~Q[0];

    //Full Adders wired together
    full_adder fa0(
      .A(Q[0]),
      .B(1'b1),
      .Cin(1'b0),
      .Y(diff[0]),
      .Cout(Cout[0])
      );
      
    full_adder fa1(
      .A(Q[1]),
      .B(1'b1),
      .Cin(Cout[0]),
      .Y(diff[1]),
      .Cout(Cout[1])
      );
      
    full_adder fa2(
      .A(Q[2]),
      .B(1'b1),
      .Cin(Cout[1]),
      .Y(diff[2]),
      .Cout(Cout[2])
      );
      
    full_adder fa3(
      .A(Q[3]),
      .B(1'b1),
      .Cin(Cout[2]),
      .Y(diff[3]),
      .Cout(Cout[3])
      );
      
    full_adder fa4(
      .A(Q[4]),
      .B(1'b1),
      .Cin(Cout[3]),
      .Y(diff[4]),
      .Cout(Cout[4])
      );
      
    full_adder fa5(
      .A(Q[5]),
      .B(1'b1),
      .Cin(Cout[4]),
      .Y(diff[5]),
      .Cout(Cout[5])
      );
      
    //Load Logic, if load = 1 use load_value else if zero is true hold the state else use the output from adders
    assign D[0] = load ? load_value[0] : (zero ? Q[0] : diff[0]);
    assign D[1] = load ? load_value[1] : (zero ? Q[1] : diff[1]);
    assign D[2] = load ? load_value[2] : (zero ? Q[2] : diff[2]);
    assign D[3] = load ? load_value[3] : (zero ? Q[3] : diff[3]);
    assign D[4] = load ? load_value[4] : (zero ? Q[4] : diff[4]);
    assign D[5] = load ? load_value[5] : (zero ? Q[5] : diff[5]);
    
    //D Flip Flops wire together
    dflip_flop dff0(
    .D(D[0]),
    .clk(clk),
    .reset(rst),
    .en(en | load),
    .Q(Q[0])
    );
    
    dflip_flop dff1(
    .D(D[1]),
    .clk(clk),
    .reset(rst),
    .en(en | load),
    .Q(Q[1])
    );
    
    dflip_flop dff2(
    .D(D[2]),
    .clk(clk),
    .reset(rst),
    .en(en | load),
    .Q(Q[2])
    );
    
    dflip_flop dff3(
    .D(D[3]),
    .clk(clk),
    .reset(rst),
    .en(en | load),
    .Q(Q[3])
    );
    
    dflip_flop dff4(
    .D(D[4]),
    .clk(clk),
    .reset(rst),
    .en(en | load),
    .Q(Q[4])
    );
    
    dflip_flop dff5(
    .D(D[5]),
    .clk(clk),
    .reset(rst),
    .en(en | load),
    .Q(Q[5])
    );
    
    //Assigns state the output of the Dflip_flops
    assign state = Q;
    
endmodule