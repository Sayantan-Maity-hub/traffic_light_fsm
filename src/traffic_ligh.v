// 3-color Traffic Light FSM
module traffic_light(
    input wire clk,       // Clock input
    input wire rst,       // Asynchronous reset
    output reg red,       // Red light
    output reg yellow,    // Yellow light
    output reg green      // Green light
);

// State encoding
typedef enum reg [1:0] {
    S_RED    = 2'b00,
    S_GREEN  = 2'b01,
    S_YELLOW = 2'b10
} state_t;

state_t state, next_state;

// State transition
always @(posedge clk or posedge rst) begin
    if (rst)
        state <= S_RED;
    else
        state <= next_state;
end

// Next state logic
always @(*) begin
    case(state)
        S_RED:    next_state = S_GREEN;
        S_GREEN:  next_state = S_YELLOW;
        S_YELLOW: next_state = S_RED;
        default:  next_state = S_RED;
    endcase
end

// Output logic
always @(*) begin
    red    = (state == S_RED);
    green  = (state == S_GREEN);
    yellow = (state == S_YELLOW);
end

endmodule