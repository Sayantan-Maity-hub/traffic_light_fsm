`timescale 1ns/1ps

module traffic_light_tb;

reg clk;
reg rst;
wire red, yellow, green;

// Instantiate FSM
traffic_light uut (
    .clk(clk),
    .rst(rst),
    .red(red),
    .yellow(yellow),
    .green(green)
);

// Clock generation
initial clk = 0;
always #5 clk = ~clk;  // 100 MHz simulation clock

// Test procedure
initial begin
    rst = 1;       // Reset FSM
    #10;
    rst = 0;       // Start FSM

    // Run for a number of cycles
    #100;
    $finish;
end

// Monitor output
initial begin
    $monitor("Time=%0t | RED=%b | GREEN=%b | YELLOW=%b", $time, red, green, yellow);
end

endmodule