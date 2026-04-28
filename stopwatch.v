//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
    );

    wire[5:0] Q, D, sum, Cout;
    wire cmp;
    
    //60 in binary
    assign cmp = (sum[5] & sum[4] & sum[3] & sum[2] & ~sum[1] & ~sum[0]);
    
    //Full Adders wired together
    full_adder fa0(
      .A(Q[0]),
      .B(1'b1),
      .Cin(1'b0),
      .Y(sum[0]),
      .Cout(Cout[0])
      );
      
    full_adder fa1(
      .A(Q[1]),
      .B(1'b0),
      .Cin(Cout[0]),
      .Y(sum[1]),
      .Cout(Cout[1])
      );
      
    full_adder fa2(
      .A(Q[2]),
      .B(1'b0),
      .Cin(Cout[1]),
      .Y(sum[2]),
      .Cout(Cout[2])
      );
      
    full_adder fa3(
      .A(Q[3]),
      .B(1'b0),
      .Cin(Cout[2]),
      .Y(sum[3]),
      .Cout(Cout[3])
      );
      
    full_adder fa4(
      .A(Q[4]),
      .B(1'b0),
      .Cin(Cout[3]),
      .Y(sum[4]),
      .Cout(Cout[4])
      );
      
    full_adder fa5(
      .A(Q[5]),
      .B(1'b0),
      .Cin(Cout[4]),
      .Y(sum[5]),
      .Cout(Cout[5])
      );
    
    
    // Logic for flip flop inputs. If cmp is 1 then reset to 0 else use output of adders
    assign D[0] = cmp ? 1'b0 : sum[0];
    assign D[1] = cmp ? 1'b0 : sum[1];
    assign D[2] = cmp ? 1'b0 : sum[2];
    assign D[3] = cmp ? 1'b0 : sum[3];
    assign D[4] = cmp ? 1'b0 : sum[4];
    assign D[5] = cmp ? 1'b0 : sum[5];
    
    //DFlip_Flops wired together
    dflip_flop dff0(
    .D(D[0]),
    .clk(clk),
    .reset(rst),
    .en(en),
    .Q(Q[0])
    );
    
    dflip_flop dff1(
    .D(D[1]),
    .clk(clk),
    .reset(rst),
    .en(en),
    .Q(Q[1])
    );
    
    dflip_flop dff2(
    .D(D[2]),
    .clk(clk),
    .reset(rst),
    .en(en),
    .Q(Q[2])
    );
    
    dflip_flop dff3(
    .D(D[3]),
    .clk(clk),
    .reset(rst),
    .en(en),
    .Q(Q[3])
    );
    
    dflip_flop dff4(
    .D(D[4]),
    .clk(clk),
    .reset(rst),
    .en(en),
    .Q(Q[4])
    );
    
    dflip_flop dff5(
    .D(D[5]),
    .clk(clk),
    .reset(rst),
    .en(en),
    .Q(Q[5])
    );
    
    //Assigns state the output of the Dflip_flops
    assign state = Q;


endmodule
